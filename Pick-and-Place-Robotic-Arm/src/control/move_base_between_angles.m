function move_base_between_angles(robot, thetaFrom, thetaTo, compensation, speedMagnitude, cfg)
%MOVE_BASE_BETWEEN_ANGLES Rotate the base joint between theta1 angles.
% Motor C uses the original gear ratio of 3. Compensation is supplied by
% the station sequence because the original scripts apply it directionally.

targetMotorDegrees = compensation + (thetaFrom - thetaTo) * cfg.gearRatio.base;
move_motor_degrees(robot.motor.base, targetMotorDegrees, ...
    speedMagnitude, cfg, "base motor C");
end
