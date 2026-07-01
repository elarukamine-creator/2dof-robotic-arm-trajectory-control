# Control Architecture

## Plant
A planar 2-link arm (Link_0 grounded → Joint 1 → Link_1 → Joint 2 → Link_2/end-effector) built in Simscape Multibody from SolidWorks import data (`Arm_DataFile2.m` → `smiData`). Link_1 = 0.100 m, Link_2 = 0.0856 m, reach = 0.1856 m. Masses: Link_0 0.377 kg, Link_1 0.109 kg, Link_2 0.092 kg. Initial state θ₁=37.3°, θ₂=−82.4°.

## Reference
Circular Cartesian path, radius 0.04 m, center (0.10, 0) m, with a 2 s ease-in and steady 2π/9 ≈ 0.698 rad/s angular rate → exactly one revolution in 10 s. Path lies fully inside the [0.0144, 0.1856] m reachable annulus.

## Kinematics
- Inverse kinematics (elbow-up, law of cosines): desired (x, y) → joint angles (controller setpoints).
- Forward kinematics: measured joint angles → actual end-effector (x, y) for comparison.
- Identical link lengths in both directions → no kinematic inconsistency.

## Actuators
Two Maxon A-max 16 brushed DC motors (R=23.1 Ω, L=0.83 mH, Kₑ≈Kₜ≈0.00918 SI, 12 V nominal), each driven by a saturation-limited PID output through a controlled voltage source.

## Controllers
Two independent PID loops (filtered derivative, N=100):
- Joint 1: P=40, I=10, D=25
- Joint 2: P=32, I=8, D=20

Different gains reflect Joint 1's larger, configuration-dependent load (moves both links) vs. Joint 2 (moves only Link_2).

## Sensing path (robustness model)
Each joint's feedback passes through:
1. A 12-bit encoder quantizer (0.001534 rad/step, i.e. 2π/4096).
2. Additive band-limited white noise (power 0.001, ≈0.01 rad std, independent seeds 12345/23451).

## Disturbances
- Joint 1: +0.5 N·m step at t = 3 s.
- Joint 2: −0.01 N·m step at t = 5 s.
Both are summed into the motor torque just before the Simscape arm.

## Behavior
Nominal: close tracking, small constant phase lag, ~10% amplitude overshoot (y peak 0.044 m vs. 0.040 m commanded). With disturbance + noise: bounded, periodic, but distorted path — the 0.5 N·m Joint‑1 disturbance dominates and the small motors cannot fully reject it.
