% MAIN Entry point for the EV3 pick-and-place robot.
% Run this script from MATLAB after connecting the EV3 brick.
%
% The default sequence is C -> A -> B -> C.
% For a custom transfer, see src/sequences/run_arbitrary_transfer.m.

projectRoot = fileparts(fileparts(mfilename("fullpath")));
addpath(genpath(fullfile(projectRoot, "src")));

cfg = robot_config();
robot = connect_robot(cfg);

% Establish the reference positions and move to the safe intermediate pose.
state = home_robot(robot, cfg);

% Execute the original series sequence.
run_station_transfer(robot, state, "C", "A", cfg);
run_station_transfer(robot, state, "A", "B", cfg);
run_station_transfer(robot, state, "B", "C", cfg);

disp("Series pick-and-place sequence completed.");
