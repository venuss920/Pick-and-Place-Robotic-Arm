# Hardware setup

## EV3 port mapping

| Device | EV3 port |
|---|---|
| Gripper motor | A |
| Arm motor | B |
| Base motor | C |
| Base home touch sensor | 1 |
| Arm home touch sensor | 3 |

These assignments are taken from the supplied MATLAB scripts. Confirm the wiring on the physical robot before running the software.

## Mechanical parameters

The original link dimensions are configured in `src/configuration/robot_config.m`:

- `l1 = 50 mm`
- `l2 = 95 mm`
- `l3 = 185 mm`
- `l4 = 110 mm`
- Base height = `70 mm`

The original motor ratios are 5 for motor B and 3 for motor C. The original base compensation value is 60 motor degrees.

## Safety checklist

1. Place the robot in a clear workspace.
2. Confirm touch sensors are connected and trigger in the expected direction.
3. Keep a hand near the EV3 stop control during initial tests.
4. Test homing before running a full transfer.
5. Verify the direction of each motor at low speed.
6. Confirm the gripper timing and station coordinates for the current mechanical setup.

The scripts are not a safety-rated controller. They do not provide collision detection, torque monitoring, or a hardware emergency-stop circuit.
