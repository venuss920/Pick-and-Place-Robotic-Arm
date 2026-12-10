function state = home_robot(robot, cfg)
%HOME_ROBOT Reference motors B/C with touch sensors and set the arm pose.
%
% This routine retains the original homing directions and timed gripper
% sequence. Test sensor polarity and motor directions on the real hardware.

disp("Starting homing procedure.");

% Home motor B (arm) using touch sensor on port 3.
while read(robot.sensor.armHome) == 0
    robot.motor.arm.Speed = -cfg.speed.homingArm;
    start(robot.motor.arm);
end
robot.motor.arm.Speed = 0;
resetRotation(robot.motor.arm);
disp("Arm motor B homed.");

% Home motor C (base) using touch sensor on port 1.
while read(robot.sensor.baseHome) == 0
    robot.motor.base.Speed = cfg.speed.homingBase;
    start(robot.motor.base);
end
robot.motor.base.Speed = 0;
resetRotation(robot.motor.base);
disp("Base motor C homed.");

% Original gripper homing sequence: close briefly, then open briefly.
robot.motor.gripper.Speed = cfg.speed.gripperClose;
start(robot.motor.gripper);
pause(cfg.timing.gripperHomingClose);
robot.motor.gripper.Speed = 0;

robot.motor.gripper.Speed = cfg.speed.gripperOpen;
start(robot.motor.gripper);
pause(cfg.timing.gripperHomingOpen);
robot.motor.gripper.Speed = 0;
disp("Gripper set to open position.");

% Calculate station and reference joint angles.
[theta1A, theta2A] = inverse_kinematics(cfg.station.A(1), cfg.station.A(2), cfg.station.A(3), cfg);
[theta1B, theta2B] = inverse_kinematics(cfg.station.B(1), cfg.station.B(2), cfg.station.B(3), cfg);
[theta1C, theta2C] = inverse_kinematics(cfg.station.C(1), cfg.station.C(2), cfg.station.C(3), cfg);
[~, theta2Intermediate] = inverse_kinematics(cfg.intermediate(1), cfg.intermediate(2), cfg.intermediate(3), cfg);
[~, theta2UpperLimit] = inverse_kinematics(cfg.upperLimit(1), cfg.upperLimit(2), cfg.upperLimit(3), cfg);

state.theta1 = struct("A", theta1A, "B", theta1B, "C", theta1C);
state.theta2 = struct("A", theta2A, "B", theta2B, "C", theta2C, ...
    "intermediate", theta2Intermediate, "upperLimit", theta2UpperLimit);

% Move arm from upper limit to the intermediate position, as in Homing.m.
targetMotorDegrees = (state.theta2.upperLimit - state.theta2.intermediate) * cfg.gearRatio.arm;
move_motor_degrees(robot.motor.arm, targetMotorDegrees, ...
    cfg.speed.homingArm / 2, cfg, "arm homing-position move");

state.theta2.safe = state.theta2.intermediate;
disp("Homing completed; arm is at the intermediate position.");
end
