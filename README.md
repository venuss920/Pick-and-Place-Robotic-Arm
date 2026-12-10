# LEGO Mindstorms EV3 Pick-and-Place Robot
Tech Stack: MATLAB · LEGO EV3 · Robotics · Forward/ Inverse Kinematics · Motor Control · Objective C

A modular MATLAB control project for a three-motor LEGO Mindstorms EV3 robotic arm. The software implements Cartesian-to-joint inverse kinematics, touch-sensor homing, encoder-feedback motor positioning, gripper actuation, predefined station transfers, and an arbitrary-coordinate transfer routine.
<img width="1176" height="669" alt="image" src="https://github.com/user-attachments/assets/0167a96e-344b-419a-bc50-19d0a7b32f68" />

## Highlights

- Modular MATLAB functions organized by responsibility.
- EV3 hardware initialization separated from motion logic.
- Inverse kinematics for the supplied robot geometry.
- Motor movement using encoder feedback and a configurable error tolerance.
- Reusable pickup and placement operations.
- Configurable station coordinates, motor speeds, gear ratios, and timing.
- A main script for the original series sequence: **C → A → B → C**.
- Basic unit tests for inverse-kinematics calculations.


## Project and Results Demonstration (Robot 2)
https://github.com/user-attachments/assets/6aefc88f-7592-468b-bd3e-a5b9e6197fe6

## System architecture

```text
main.m
  |
  +-- robot_config
  +-- connect_robot
  +-- home_robot
  |
  +-- run_station_transfer(C, A)
  |      +-- pick
  |      +-- move_base_between_angles
  |      +-- place
  |
  +-- run_station_transfer(A, B)
  |
  +-- run_station_transfer(B, C)

Reusable lower-level modules:
  inverse_kinematics
  move_motor_degrees
  move_arm_to_angle
  move_base_between_angles
  set_gripper
```

## Repository structure

```text
Pick-and-Place-Robotic-Arm/
├── src/
│   ├── main.m
│   ├── configuration/
│   │   └── robot_config.m
│   ├── hardware/
│   │   ├── connect_robot.m
│   │   └── home_robot.m
│   ├── kinematics/
│   │   └── inverse_kinematics.m
│   ├── control/
│   │   ├── move_motor_degrees.m
│   │   ├── move_arm_to_angle.m
│   │   ├── move_base_between_angles.m
│   │   └── set_gripper.m
│   └── operations/
│       ├── pick.m
│       └── place.m
│   └── sequences/
│       ├── run_station_transfer.m
│       └── run_arbitrary_transfer.m
├── tests/
│   └── test_inverse_kinematics.m
├── docs/
│   └── hardware_setup.md
├── README.md
├── LICENSE
└── .gitignore
```

## Hardware mapping

| Component | EV3 port | Purpose |
|---|---:|---|
| Gripper motor | A | Open and close end-effector |
| Arm motor | B | Arm joint (`theta2`) |
| Base motor | C | Base joint (`theta1`) |
| Base touch sensor | 1 | Base homing reference |
| Arm touch sensor | 3 | Arm homing reference |

The mapping is based on the original supplied MATLAB code. Check the physical wiring before execution.

## Configuration

Robot dimensions, station coordinates, gear ratios, motor speeds, timing, and feedback settings are centralized in:

```matlab
src/configuration/robot_config.m
```

The original geometry is retained:

| Parameter | Value |
|---|---:|
| `l1` | 50 mm |
| `l2` | 95 mm |
| `l3` | 185 mm |
| `l4` | 110 mm |
| Robot base height | 70 mm |
| Arm motor gear ratio | 5 |
| Base motor gear ratio | 3 |
| Base compensation | 60 motor degrees |

Review these values against the physical robot before use.

## Running the predefined sequence

1. Install MATLAB and the LEGO MINDSTORMS EV3 support package compatible with your MATLAB release.
2. Connect the EV3 brick and verify the motor and sensor ports.
3. Open the project folder in MATLAB.
4. Review `src/configuration/robot_config.m`.
5. Test homing in a clear workspace.
6. Run:

```matlab
run("src/main.m")
```

The main sequence performs:

```text
C -> A -> B -> C
```

## Running an arbitrary transfer

After connecting and homing the robot, use the function with source and destination coordinates in millimetres:

```matlab
cfg = robot_config();
robot = connect_robot(cfg);
state = home_robot(robot, cfg);

fromXYZ = [0, 117.83, 0];
toXYZ   = [117.83, 0, 0];

run_arbitrary_transfer(robot, state, fromXYZ, toXYZ, cfg);
```

## Running tests

The inverse-kinematics tests do not require an EV3 connection:

```matlab
addpath(genpath("src"));
results = runtests("tests");
table(results)
```

The tests cover the expected base angles for the three supplied stations, a finite intermediate-position solution, and an unreachable-height error.

## Control approach

### Inverse kinematics

`inverse_kinematics.m` calculates the base and arm angles from Cartesian `(x, y, z)` coordinates. The original piecewise vertical-angle calculation and link dimensions are retained. The base angle uses `atan2d(y, x)` to handle axis-aligned and quadrant coordinates more robustly than the original `atand(y/x)` expression.

### Motor feedback

`move_motor_degrees.m` uses the EV3 motor rotation reading to calculate the remaining position error. The motor direction is selected from the sign of that error, and movement ends when the error is within the configured tolerance. A timeout is included to avoid an indefinitely running feedback loop.

### Pick and place

- `pick.m`: lower arm → close gripper → raise arm.
- `place.m`: lower arm → open gripper → raise arm.

The original timed gripper actuation and arm gear ratio are configurable.

## Safety and limitations

- This is an educational/project-level controller, not a safety-rated industrial robot controller.
- Test motor direction, touch-sensor polarity, gripper movement, and homing at low speed before full operation.
- The controller does not implement collision detection, trajectory planning, torque monitoring, or a hardware emergency stop.
- The kinematic model uses the supplied link geometry and a simplified vertical-angle relationship. Validate the reachable workspace on the real mechanism.
- The base compensation and station transition logic should be verified physically before unattended operation.
- MATLAB EV3 API behaviour can vary by MATLAB release and support-package version.

## License

This project is distributed under the MIT License. See `LICENSE`.
