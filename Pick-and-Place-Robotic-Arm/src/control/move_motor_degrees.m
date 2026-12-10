function move_motor_degrees(motorHandle, targetDegrees, speedMagnitude, cfg, label)
%MOVE_MOTOR_DEGREES Rotate a motor using encoder feedback.
%
% The control strategy follows the original project: direction is selected
% from the remaining encoder error, and the motor stops within tolerance.
% A timeout is added to prevent an endless loop if a motor stalls or a
% sensor/connection fails.

arguments
    motorHandle
    targetDegrees (1,1) double
    speedMagnitude (1,1) double {mustBePositive}
    cfg struct
    label (1,1) string = "motor"
end

resetRotation(motorHandle);
motorHandle.Speed = 0;
start(motorHandle);

timer = tic;
errorDegrees = targetDegrees;

try
    while abs(errorDegrees) > cfg.motion.toleranceDeg
        if toc(timer) > cfg.motion.timeoutSec
            error("PickPlace:MotorTimeout", ...
                "%s did not reach its target within %.1f seconds (remaining error %.2f deg).", ...
                label, cfg.motion.timeoutSec, errorDegrees);
        end

        motorHandle.Speed = speedMagnitude * sign(errorDegrees);
        errorDegrees = targetDegrees - readRotation(motorHandle);
        pause(cfg.motion.loopPause);
    end

    motorHandle.Speed = 0;
    resetRotation(motorHandle);
catch exception
    motorHandle.Speed = 0;
    rethrow(exception);
end
end
