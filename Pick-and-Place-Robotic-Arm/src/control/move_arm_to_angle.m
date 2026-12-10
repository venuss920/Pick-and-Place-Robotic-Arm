function move_arm_to_angle(robot, thetaFrom, thetaTo, speedMagnitude, cfg)
%MOVE_ARM_TO_ANGLE Move the arm joint from thetaFrom to thetaTo.
% Motor B uses the original gear ratio of 5.

deltaMotorDegrees = (thetaFrom - thetaTo) * cfg.gearRatio.arm;
move_motor_degrees(robot.motor.arm, deltaMotorDegrees, ...
    speedMagnitude, cfg, "arm motor B");
end
