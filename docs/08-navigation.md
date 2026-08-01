# Sprint 8: Navigation

## Objective

Run an autonomous AMR navigation workflow in the simulated warehouse.

## Commands

Suggested folders:

```bash
mkdir -p ros2_ws/src assets/maps runs/sprint-08
```

Common ROS 2 checks:

```bash
ros2 topic hz /scan
ros2 topic echo /amcl_pose
ros2 action list
```

## Why

Navigation is the first point where Isaac Sim becomes an AMR engineering tool instead of a graphics-rich sandbox.

## Concept

Validate:

- map source
- occupancy grid
- TF tree
- odometry
- localization
- planner
- controller
- costmaps
- goal execution
- obstacle behavior

## Demo

Use the warehouse scene and robot to send one Nav2 goal from RViz.

## Exercise

Send three goals:

- short straight path
- turn around rack or obstacle
- longer route across warehouse

Record success, path quality, recovery behavior, and failures in `runs/sprint-08/nav2_goal_tests.md`.

## Review

If navigation fails, debug in this order: TF, clock, odometry, scan, map, localization, costmaps, planner, controller.

## Connection

This should feel like debugging a real AMR, except you control the world and can replay failures.

