
                                      

smiData = struct;
smiData.RigidTransform = struct;
smiData.RigidTransform(1).translation = ...
  [0 100 5.0000000000000044];
smiData.RigidTransform(1).angle = 3.1415926535897931;
smiData.RigidTransform(1).axis = [1 0 0];
smiData.RigidTransform(1).ID = 'B[Link_0-1:-:Link_1-1]';
smiData.RigidTransform(1).ID = convertCharsToStrings( ...
  smiData.RigidTransform(1).ID);
smiData.RigidTransform(2).translation = ...
  [-84.999999999999488 -1.0942358130705543E-12 -17.500000000000007];
smiData.RigidTransform(2).angle = 0;
smiData.RigidTransform(2).axis = [0 0 0];
smiData.RigidTransform(2).ID = 'F[Link_0-1:-:Link_1-1]';
smiData.RigidTransform(2).ID = convertCharsToStrings( ...
  smiData.RigidTransform(2).ID);
smiData.RigidTransform(3).translation = ...
  [0 0 0];
smiData.RigidTransform(3).angle = 2.0943951023931953;
smiData.RigidTransform(3).axis = [-0.57735026918962584 -0.57735026918962584 ...
                                  -0.57735026918962584];
smiData.RigidTransform(3).ID = 'B[Link_0-1:-:]';
smiData.RigidTransform(3).ID = convertCharsToStrings( ...
  smiData.RigidTransform(3).ID);
smiData.RigidTransform(4).translation = ...
  [21.811290769468009 0 153.95071214934183];
smiData.RigidTransform(4).angle = 2.0943951023931953;
smiData.RigidTransform(4).axis = [-0.57735026918962584 -0.57735026918962584 ...
                                  -0.57735026918962584];
smiData.RigidTransform(4).ID = 'F[Link_0-1:-:]';
smiData.RigidTransform(4).ID = convertCharsToStrings( ...
  smiData.RigidTransform(4).ID);
smiData.RigidTransform(5).translation = ...
  [85.615305239366251 0 -2.5000000000000022];
smiData.RigidTransform(5).angle = 0;
smiData.RigidTransform(5).axis = [0 0 0];
smiData.RigidTransform(5).ID = 'B[Link_1-1:-:Link_2-1]';
smiData.RigidTransform(5).ID = convertCharsToStrings( ...
  smiData.RigidTransform(5).ID);
smiData.RigidTransform(6).translation = ...
  [-85.000000000003553 -1.1297629498585593E-12 -17.500000000000028];
smiData.RigidTransform(6).angle = 0;
smiData.RigidTransform(6).axis = [0 0 0];
smiData.RigidTransform(6).ID = 'F[Link_1-1:-:Link_2-1]';
smiData.RigidTransform(6).ID = convertCharsToStrings( ...
  smiData.RigidTransform(6).ID);
smiData.RigidTransform(7).translation = ...
  [21.811290769468009 0 153.95071214934183];
smiData.RigidTransform(7).angle = 0;
smiData.RigidTransform(7).axis = [0 0 0];
smiData.RigidTransform(7).ID = 'RootGround[Link_0-1]';
smiData.RigidTransform(7).ID = convertCharsToStrings( ...
  smiData.RigidTransform(7).ID);
smiData.Solid = struct;
smiData.Solid(1).mass = 0.1088638417314101;
smiData.Solid(1).CoM = [-11.512068656083706 -3.3426251486127385 0.33116710110164504 ...
                        ];
smiData.Solid(1).MoI = [15.298375233457957 349.212796937735 359.5802462709994 ...
                        ];
smiData.Solid(1).PoI = [-0.1205088622047561 2.9683176425404683 3.2516993739957165 ...
                        ];
smiData.Solid(1).color = [0.49803921568627452 0.49803921568627452 0.49803921568627452 ...
                          ];
smiData.Solid(1).opacity = 1;
smiData.Solid(1).ID = 'Link_1*:*Default';
smiData.Solid(1).ID = convertCharsToStrings(smiData.Solid(1).ID);
smiData.Solid(2).mass = 0.37725282318667996;
smiData.Solid(2).CoM = [-0.82358756940461608 15.673836650852042 0.025577585043776236 ...
                        ];
smiData.Solid(2).MoI = [603.18874226260857 945.54363096917575 614.52199711319179 ...
                        ];
smiData.Solid(2).PoI = [-0.81359110516600952 -0.0079455362461593477 12.454127745871194 ...
                        ];
smiData.Solid(2).color = [0.49803921568627452 0.49803921568627452 0.49803921568627452 ...
                          ];
smiData.Solid(2).opacity = 1;
smiData.Solid(2).ID = 'Link_0*:*Default';
smiData.Solid(2).ID = convertCharsToStrings(smiData.Solid(2).ID);
smiData.Solid(3).mass = 0.092226717565734154;
smiData.Solid(3).CoM = [-17.230103270849757 -3.13880468082188 0.4111742513206576 ...
                        ];
smiData.Solid(3).MoI = [11.154390145615535 313.13631950127365 318.250368631122 ...
                        ];
smiData.Solid(3).PoI = [-0.11902753273230282 2.5699343833050059 3.0318072053885752 ...
                        ];
smiData.Solid(3).color = [0.49803921568627452 0.49803921568627452 0.49803921568627452 ...
                          ];
smiData.Solid(3).opacity = 1;
smiData.Solid(3).ID = 'Link_2*:*Default';
smiData.Solid(3).ID = convertCharsToStrings(smiData.Solid(3).ID);
smiData.PlanarJoint = struct;
smiData.PlanarJoint.Rz = struct;
smiData.PlanarJoint.Rz.Pos = 0;
smiData.PlanarJoint.Px = struct;
smiData.PlanarJoint.Px.Pos = 0;
smiData.PlanarJoint.Py = struct;
smiData.PlanarJoint.Py.Pos = 0;
smiData.PlanarJoint.ID = '[Link_0-1:-:]';
smiData.PlanarJoint.ID = convertCharsToStrings( ...
  smiData.PlanarJoint.ID);
smiData.RevoluteJoint = struct;
smiData.RevoluteJoint(1).Rz = struct;
smiData.RevoluteJoint(1).Rz.Pos = 37.3;
smiData.RevoluteJoint(1).ID = '[Link_0-1:-:Link_1-1]';
smiData.RevoluteJoint(1).ID = convertCharsToStrings( ...
  smiData.RevoluteJoint(1).ID);
smiData.RevoluteJoint(2).Rz = struct;
smiData.RevoluteJoint(2).Rz.Pos =  -82.4;
smiData.RevoluteJoint(2).ID = '[Link_1-1:-:Link_2-1]';
smiData.RevoluteJoint(2).ID = convertCharsToStrings( ...
  smiData.RevoluteJoint(2).ID);
