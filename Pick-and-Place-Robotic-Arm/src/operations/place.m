function place(robot, theta2From, theta2Target, cfg)
%PLACE Lower the arm, open the gripper, and raise the arm.

pause(cfg.timing.pauseBeforeArmMotion);
disp("Starting placement motion: arm lowering.");
move_arm_to_angle(robot, theta2From, theta2Target, cfg.speed.armDown, cfg);

set_gripper(robot, "open", cfg);

disp("Placement motion: arm raising.");
move_arm_to_angle(robot, theta2Target, theta2From, cfg.speed.armUp, cfg);
end
