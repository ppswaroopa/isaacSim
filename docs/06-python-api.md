# Sprint 6: Python API

## Objective

Make scene setup and tests repeatable without manual UI steps.

## Commands

Create script folders:

```bash
mkdir -p isaac/scripts runs/sprint-06
```

Run Isaac scripts from inside the Isaac Sim environment or container:

```bash
./python.sh /workspace/isaac/scripts/<script_name>.py
```

## Why

Manual UI work is useful for orientation but poor for engineering. Python scripts make scenes reproducible, reviewable, and testable.

## Concept

Focus on:

- `SimulationApp`
- world and scene lifecycle
- creating prims
- loading USD
- spawning robots
- stepping simulation
- resetting simulation
- collecting sensor data

## Demo

Write a script that creates a ground plane, cube, light, camera, and saves the stage.

## Exercise

Create a repeatable script that:

- loads the warehouse scene
- spawns the robot
- attaches sensors
- runs a short motion sequence
- saves one camera image

## Review

If a demo cannot be repeated from a clean container, it is not yet a good engineering artifact.

## Connection

This is the Isaac equivalent of moving from hand-edited Gazebo worlds to launch files, xacro, fixtures, and automated simulation tests.

