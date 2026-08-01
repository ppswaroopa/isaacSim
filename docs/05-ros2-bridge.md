# Sprint 5: ROS 2 Bridge

## Objective

Make Isaac Sim behave like a ROS 2 robot.

## Commands

Use Humble by default on Ubuntu 22.04:

```bash
source /opt/ros/humble/setup.bash
```

Start Isaac Sim with ROS 2 bridge enabled:

```bash
ACCEPT_EULA=Y ISAAC_EXTRA_ARGS="--enable isaacsim.ros2.bridge" ./scripts/run_isaac_webrtc_container.sh
```

Inspect topics:

```bash
ros2 topic list
ros2 topic echo /clock
ros2 topic echo /scan
ros2 run tf2_tools view_frames
```

Send velocity:

```bash
ros2 topic pub /cmd_vel geometry_msgs/msg/Twist "{linear: {x: 0.2}, angular: {z: 0.0}}" -r 10
```

## Why

Your existing AMR software becomes valuable in Isaac Sim when ROS 2 nodes can treat the simulator like a physical robot.

## Concept

Bridge the simulation clock, TF, command topics, sensor topics, services, and actions. Validate QoS early because RViz, Nav2, and sensor streams can fail silently when QoS expectations disagree.

Target topics:

- `/clock`
- `/tf`
- `/tf_static`
- `/cmd_vel`
- `/scan`
- RGB camera topics
- depth camera topics
- IMU topic

## Demo

Drive the robot from an external ROS 2 terminal using `/cmd_vel`. Visualize `/scan`, camera, and TF in RViz.

## Exercise

Create a bridge validation note in `runs/sprint-05/ros2_bridge_check.md` with:

- topic list
- frame tree screenshot or summary
- command velocity test result
- sensor topic rates
- QoS issues

## Review

If Isaac publishes data but RViz does not show it, check simulation play state, ROS domain, bridge extension, QoS, and clock.

## Connection

The goal is not a special Isaac-only robotics stack. The goal is to run standard ROS 2 tools against a simulated AMR with realistic enough timing and sensor behavior.

