function set_gripper(robot, action, cfg)
%SET_GRIPPER Open or close the end-effector using the original timed motion.

switch lower(string(action))
    case "close"
        speed = cfg.speed.gripperClose;
        message = "Gripper closed.";
    case "open"
        speed = cfg.speed.gripperOpen;
        message = "Gripper opened.";
    otherwise
        error("PickPlace:InvalidGripperAction", ...
            "Action must be 'open' or 'close'.");
end

robot.motor.gripper.Speed = speed;
start(robot.motor.gripper);
pause(cfg.timing.gripperActuation);
robot.motor.gripper.Speed = 0;
disp(message);
end
