# Sprint 2: USD Fundamentals

## Objective

Understand how Isaac Sim stores and composes worlds.

## Commands

Create the sprint output folder:

```bash
mkdir -p runs/sprint-02 isaac/scenes
```

## Why

USD is the core file and scene representation. If USD feels mysterious, Isaac Sim will feel unpredictable. For robotics work, USD replaces much of what SDF, URDF fragments, and world files do in Gazebo workflows.

## Concept

Focus on:

- prim hierarchy
- references
- layers
- transforms
- naming conventions
- collision and physics schemas
- asset reuse

Use references for reusable assets. Use layers when separating base environment, robot, sensors, and experiment-specific changes.

## Demo

Build a warehouse hierarchy:

```text
/World
  /Warehouse
    /Floor
    /Racks
    /Boxes
  /Robots
    /AMR_01
  /Sensors
  /Lights
  /Cameras
```

## Exercise

Create `isaac/scenes/warehouse_base.usd` with:

- floor
- rack placeholders
- boxes
- lights
- camera
- robot placeholder

Use clear names and stable hierarchy. Do not optimize visuals yet.

## Review

Check whether a future script could reliably find each object by path. If not, rename or reorganize before moving on.

## Connection

For ROS 2, clean USD paths make it easier to map simulation objects to robot frames, sensors, and test fixtures.

