%% add_noise.m
% Adds SENSOR MEASUREMENT NOISE + 12-bit ENCODER QUANTIZER to each joint's
% feedback, the way the reference (Arm_v1.slx) does inside its Sensor blocks:
%
%     robot theta_k --> Quantizer --->(+)
%                                      (SumN)---> error Sum (feedback input)
%     BLWN --> NoiseGain ------------>(+)
%
% The TRUE angle still feeds forward kinematics untouched - only the
% controller sees the quantized + noisy measurement.
%
% Result is saved as <MODEL>_noise.slx; the base model is untouched.
% Run this on Arm_dist (which already has the disturbance + joint damping),
% so the final model contains disturbance + damping + noise together.
% ---------------------------------------------------------------------------
% HOW TO RUN
%   1) Make sure Arm_dist.slx is SAVED with the joint damping you added.
%   2) Current Folder = the folder with Arm_dist.slx.
%   3) Press the green RUN button.
% ---------------------------------------------------------------------------

clc;

% ===================== EDIT THESE IF NEEDED ================================
MODEL        = 'Arm_dist';   % base model (the one with disturbance + damping)
PLANT_HINT   = 'robot';      % first letters of your robot/plant block
ADD_ENCODER  = true;         % true = add 12-bit quantizer too; false = noise only
NOISE_STD    = 0.01;         % measurement noise std [rad]  (~0.57 deg)
NOISE_TS     = 1e-3;         % noise sample time [s]
NOISE_SEED   = 12345;        % RNG seed
QUANT_BITS   = 12;           % encoder resolution [bit]
% ==========================================================================

OUT_MODEL     = [MODEL '_noise'];
quantInterval = 2*pi/2^QUANT_BITS;     % [rad] per encoder step

% --- fresh working copy so the base model is never modified ---
load_system(MODEL);
if bdIsLoaded(OUT_MODEL); close_system(OUT_MODEL, 0); end
if exist([OUT_MODEL '.slx'], 'file'); delete([OUT_MODEL '.slx']); end
save_system(MODEL, OUT_MODEL);
close_system(MODEL, 0);
load_system(OUT_MODEL);
fprintf('Working on a copy: %s.slx (original untouched)\n', OUT_MODEL);

% --- locate the plant block (used to recognise the feedback wires) ---
subs  = find_system(OUT_MODEL, 'SearchDepth', 1, 'BlockType', 'SubSystem');
plant = '';
for i = 1:numel(subs)
    if startsWith(lower(strtrim(get_param(subs{i}, 'Name'))), lower(PLANT_HINT))
        plant = subs{i}; break;
    end
end
assert(~isempty(plant), 'No subsystem name starts with "%s".', PLANT_HINT);
plantName = get_param(plant, 'Name');
fprintf('Found plant block: "%s"\n', plantName);

% --- find every Sum input driven by the plant: those are the controller
%     error junctions' feedback inputs. Splice the sensor in on each. ---
sums  = find_system(OUT_MODEL, 'SearchDepth', 1, 'BlockType', 'Sum');
count = 0;
for s = 1:numel(sums)
    sp_h = get_param(sums{s}, 'PortHandles');
    for p = 1:numel(sp_h.Inport)
        iport = sp_h.Inport(p);
        lh    = get_param(iport, 'Line');
        if lh == -1, continue; end
        srcPort = get_param(lh, 'SrcPortHandle');
        srcBlk  = get_param(srcPort, 'Parent');
        if ~strcmp(get_param(srcBlk, 'Name'), plantName), continue; end

        % this Sum input is fed by the robot -> a feedback measurement
        count = count + 1;
        delete_line(lh);                       % remove only this branch (FK branch stays)

        sp = get_param(sums{s}, 'Position');   % [l t r b]
        bx = max(sp(1) - 60, 320);
        by = sp(4) + 150;

        sName = sprintf('%s/SumN%d',      OUT_MODEL, count);
        gName = sprintf('%s/NoiseGain%d', OUT_MODEL, count);
        nName = sprintf('%s/Noise%d',     OUT_MODEL, count);
        qName = sprintf('%s/QuantN%d',    OUT_MODEL, count);

        add_block('simulink/Math Operations/Sum', sName, ...
            'Inputs', '++', 'Position', [bx by bx+30 by+30]);
        add_block('simulink/Sources/Band-Limited White Noise', nName, ...
            'Cov', num2str(NOISE_TS), 'Ts', num2str(NOISE_TS), ...
            'seed', ['[' num2str(NOISE_SEED) ']'], ...
            'Position', [max(bx-280,20) by+55 max(bx-220,80) by+95]);
        add_block('simulink/Math Operations/Gain', gName, ...
            'Gain', num2str(NOISE_STD), 'Position', [max(bx-160,120) by+60 max(bx-130,150) by+90]);

        nph = get_param(nName, 'PortHandles');
        gph = get_param(gName, 'PortHandles');
        sph = get_param(sName, 'PortHandles');

        add_line(OUT_MODEL, nph.Outport(1), gph.Inport(1), 'autorouting', 'on'); % BLWN -> Gain
        add_line(OUT_MODEL, gph.Outport(1), sph.Inport(2), 'autorouting', 'on'); % Gain -> SumN(+)

        if ADD_ENCODER
            add_block('simulink/Discontinuities/Quantizer', qName, ...
                'QuantizationInterval', num2str(quantInterval), ...
                'Position', [max(bx-140,160) by-5 max(bx-105,195) by+25]);
            qph = get_param(qName, 'PortHandles');
            add_line(OUT_MODEL, srcPort,        qph.Inport(1), 'autorouting', 'on'); % robot -> Quantizer
            add_line(OUT_MODEL, qph.Outport(1), sph.Inport(1), 'autorouting', 'on'); % Quantizer -> SumN(+)
        else
            add_line(OUT_MODEL, srcPort, sph.Inport(1), 'autorouting', 'on');        % robot -> SumN(+)
        end
        add_line(OUT_MODEL, sph.Outport(1), iport, 'autorouting', 'on');             % SumN -> error Sum

        fprintf('  Sensor #%d on "%s": encoder=%d, noise std=%.3g rad\n', ...
                count, get_param(sums{s}, 'Name'), ADD_ENCODER, NOISE_STD);
    end
end
assert(count >= 1, 'No plant-driven Sum inputs found - could not locate the feedback wires.');

% --- refresh and save ---
set_param(OUT_MODEL, 'SimulationCommand', 'update');
save_system(OUT_MODEL);
open_system(OUT_MODEL);
encMsg = ''; if ADD_ENCODER, encMsg = ' + 12-bit encoder'; end
fprintf('Done. Noise%s added on %d feedback paths, saved to %s.slx\n', ...
        encMsg, count, OUT_MODEL);