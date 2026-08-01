# Sprint 4: Sensors

## Objective

Learn Isaac Sim sensor creation, visualization, and data export for AMR use cases.

## Commands

```bash
mkdir -p runs/sprint-04 assets/datasets/sensor-smoke-test
```

## Why

For AMRs, simulation is valuable only when sensor behavior is good enough to test perception, localization, mapping, and navigation.

## Concept

Start with:

- RGB camera
- depth camera
- 2D or 3D LiDAR
- IMU
- RTX sensor variants where they improve realism

Track for every sensor:

- prim path
- frame name
- pose relative to base
- update rate
- resolution or scan settings
- noise model if used
- output format

## Demo

Attach RGB, depth, LiDAR, and IMU to the imported AMR. Visualize output in Isaac Sim before publishing to ROS 2.

## Exercise

Save:

- one RGB image
- one depth image
- one point cloud or scan capture
- one IMU output sample

Store outputs under `runs/sprint-04/`.

## Review

Compare simulated sensor placement to a real AMR. Check frame conventions before moving to ROS 2.

## Connection

Gazebo sensors are usually configured through SDF plugins. Isaac sensors are scene objects and extension-backed data producers, which makes the visual scene and sensor pipeline more tightly connected.

