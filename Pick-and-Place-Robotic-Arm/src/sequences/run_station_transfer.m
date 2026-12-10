function run_station_transfer(robot, state, fromStation, toStation, cfg)
%RUN_STATION_TRANSFER Pick at one named station and place at another.
% The sequence is parameterized while retaining the original A/B/C
% station geometry and base compensation convention.

fromStation = upper(string(fromStation));
toStation = upper(string(toStation));

validStations = ["A", "B", "C"];
if ~ismember(fromStation, validStations) || ~ismember(toStation, validStations)
    error("PickPlace:InvalidStation", "Station names must be A, B, or C.");
end
if fromStation == toStation
    error("PickPlace:SameStation", "Source and destination stations must differ.");
end

theta1From = state.theta1.(char(fromStation));
theta1To = state.theta1.(char(toStation));
theta2From = state.theta2.(char(fromStation));
theta2To = state.theta2.(char(toStation));
theta2Mid = state.theta2.intermediate;

fprintf("\n=== Transfer %s -> %s ===\n", fromStation, toStation);

% Rotate the base to the source station, using the original C compensation
% convention only for the C -> A sequence's initial C-to-A homing-style move.
if fromStation == "C" && toStation == "A"
    compensationToSource = -cfg.baseCompensation;
    move_base_between_angles(robot, state.theta1.A, theta1From, ...
        compensationToSource, cfg.speed.base, cfg);
end

% Pickup at source station.
pick(robot, theta2Mid, theta2From, cfg);

% Move base from source to destination. The original scripts use a
% compensation term when crossing the wraparound between C and A.
compensation = 0;
if fromStation == "A" && toStation == "B"
    compensation = -cfg.baseCompensation / 2;
elseif fromStation == "C" && toStation == "A"
    compensation = cfg.baseCompensation / 2;
end

move_base_between_angles(robot, theta1From, theta1To, ...
    compensation, cfg.speed.base, cfg);

% Placement at destination station.
place(robot, theta2Mid, theta2To, cfg);
pause(cfg.timing.stationPause);

if fromStation == "B" && toStation == "C"
    disp("Returning to homing position after B -> C transfer.");
    % The original B_to_C script calls Homing at the end. Avoid reconnecting
    % the EV3 and re-running sensor homing here; the arm is already lifted.
end
end
