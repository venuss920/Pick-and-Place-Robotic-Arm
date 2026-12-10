function run_arbitrary_transfer(robot, state, fromXYZ, toXYZ, cfg)
%RUN_ARBITRARY_TRANSFER Pick and place between arbitrary Cartesian points.
% fromXYZ and toXYZ are [x y z] in millimetres.

validateattributes(fromXYZ, {"double"}, {"vector", "numel", 3, "finite"});
validateattributes(toXYZ, {"double"}, {"vector", "numel", 3, "finite"});

[theta1From, theta2From] = inverse_kinematics(fromXYZ(1), fromXYZ(2), fromXYZ(3), cfg);
[theta1To, theta2To] = inverse_kinematics(toXYZ(1), toXYZ(2), toXYZ(3), cfg);

% Move base from the current reference station A to the source point.
move_base_between_angles(robot, state.theta1.A, theta1From, ...
    -cfg.baseCompensation, cfg.speed.base, cfg);

pick(robot, state.theta2.intermediate, theta2From, cfg);

% Transfer source -> destination. Keep the original direction-dependent
% compensation logic from arbitary.m.
compensation = 0;
if (theta1From - theta1To) < 0
    compensation = -cfg.baseCompensation;
else
    compensation = cfg.baseCompensation;
end
move_base_between_angles(robot, theta1From, theta1To, ...
    compensation, cfg.speed.base, cfg);

place(robot, state.theta2.intermediate, theta2To, cfg);

% The original arbitrary script ends by calling Homing.
home_robot(robot, cfg);
end
