function tests = test_inverse_kinematics
%TEST_INVERSE_KINEMATICS Basic MATLAB unit tests for the kinematics function.
tests = functiontests(localfunctions);
end

function testStationBaseAngles(testCase)
cfg = robot_config();

thetaA = inverse_kinematics(cfg.station.A(1), cfg.station.A(2), cfg.station.A(3), cfg);
thetaB = inverse_kinematics(cfg.station.B(1), cfg.station.B(2), cfg.station.B(3), cfg);
thetaC = inverse_kinematics(cfg.station.C(1), cfg.station.C(2), cfg.station.C(3), cfg);

verifyEqual(testCase, thetaA, -90, "AbsTol", 1e-10);
verifyEqual(testCase, thetaB, 0, "AbsTol", 1e-10);
verifyEqual(testCase, thetaC, 90, "AbsTol", 1e-10);
end

function testIntermediateHeightIsFinite(testCase)
cfg = robot_config();
[theta1, theta2] = inverse_kinematics(0, 117.83, 150, cfg);

verifyTrue(testCase, isfinite(theta1));
verifyTrue(testCase, isfinite(theta2));
end

function testUnreachableHeightRaisesError(testCase)
cfg = robot_config();
verifyError(testCase, @() inverse_kinematics(0, 100, 10000, cfg), ...
    "PickPlace:UnreachableHeight");
end
