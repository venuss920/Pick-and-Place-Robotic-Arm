function cfg = robot_config()
%ROBOT_CONFIG Central configuration for the EV3 pick-and-place robot.
% Dimensions and gear ratios are retained from the supplied project code.
%
% Verify these values against the physical robot before operation.

% EV3 connections
cfg.motorPorts = struct("gripper", "A", "arm", "B", "base", "C");
cfg.touchSensorPorts = struct("base", 1, "arm", 3);

% Link dimensions (mm)
cfg.links = struct("l1", 50, "l2", 95, "l3", 185, "l4", 110);
cfg.robotBaseHeight = 70;

% Motor gear ratios
cfg.gearRatio = struct("arm", 5, "base", 3);

% Original base compensation value (motor degrees)
cfg.baseCompensation = 60;

% Motor speeds (EV3 speed units, as used in the original scripts)
cfg.speed = struct( ...
    "armDown", 15, ...
    "armUp", 30, ...
    "base", 30, ...
    "homingArm", 30, ...
    "homingBase", 30, ...
    "gripperClose", 20, ...
    "gripperOpen", -20);

% Timings and feedback tolerances
cfg.timing.pauseBeforeArmMotion = 1.0;
cfg.timing.gripperActuation = 0.3;
cfg.timing.gripperHomingClose = 1.0;
cfg.timing.gripperHomingOpen = 0.3;
cfg.timing.stationPause = 1.0;

cfg.motion.toleranceDeg = 0.5;
cfg.motion.loopPause = 0.01;
cfg.motion.timeoutSec = 20;

% Station coordinates (mm), as supplied in Homing.m
cfg.station.A = [0, -117.83, 110];
cfg.station.B = [117.83, 0, 0];
cfg.station.C = [0, 117.83, 0];
cfg.intermediate = [0, 117.83, 150];
cfg.upperLimit = [0, -117.83, 203.34];
end
