function pick(robot, theta2From, theta2Target, cfg)
%PICK Lower the arm, close the gripper, and raise the arm.

pause(cfg.timing.pauseBeforeArmMotion);
disp("Starting pickup motion: arm lowering.");
move_arm_to_angle(robot, theta2From, theta2Target, cfg.speed.armDown, cfg);

set_gripper(robot, "close", cfg);

disp("Pickup motion: arm raising.");
move_arm_to_angle(robot, theta2Target, theta2From, cfg.speed.armUp, cfg);
end
