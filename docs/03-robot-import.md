# Sprint 3: Robot Import

## Objective

Bring a mobile robot into Isaac Sim and make it drive correctly.

## Commands

Suggested folders:

```bash
mkdir -p assets/robots isaac/scenes runs/sprint-03
```

## Why

A robot that looks right but has bad articulation, collision, mass, or wheel settings is useless for navigation testing.

## Concept

Isaac imports URDF into an articulation. Validate both visual and physical behavior:

- visual meshes
- collision meshes
- joint axes
- wheel radius and separation
- mass and inertia
- friction
- drive type
- articulation root

## Demo

Import TurtleBot or Husky first. Then import or build a simple differential-drive AMR.

## Exercise

Create `isaac/scenes/diff_drive_import_test.usd` where the robot can:

- drive forward
- rotate in place
- stop cleanly
- collide with a box
- reset without breaking articulation

## Review

Document every importer setting that changed behavior. If the robot drifts, bounces, sinks, jitters, or rotates around the wrong point, capture it in `docs/gotchas.md`.

## Connection

URDF usually describes robot structure, not a complete high-fidelity simulator model. Isaac Sim needs additional attention to physics properties and RTX-ready sensor placement.

