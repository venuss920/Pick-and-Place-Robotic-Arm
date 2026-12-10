function robot = connect_robot(cfg)
%CONNECT_ROBOT Connect to the EV3 brick and initialize sensors and motors.

myev3 = legoev3;

robot.ev3 = myev3;
robot.motor.gripper = motor(myev3, cfg.motorPorts.gripper);
robot.motor.arm = motor(myev3, cfg.motorPorts.arm);
robot.motor.base = motor(myev3, cfg.motorPorts.base);

robot.sensor.baseHome = touchSensor(myev3, cfg.touchSensorPorts.base);
robot.sensor.armHome = touchSensor(myev3, cfg.touchSensorPorts.arm);

disp("EV3 connection and peripheral initialization completed.");
end
