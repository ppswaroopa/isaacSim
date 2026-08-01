# Sprint 1: Orientation

## Objective

Become comfortable moving around Isaac Sim without stopping to read UI docs.

## Commands

Start Isaac Sim:

```bash
ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

Capture notes:

```bash
mkdir -p runs/sprint-01
```

## Why

Before scripting Isaac Sim, you need a mental map of what the simulator is showing: stage, viewport, physics world, assets, and object properties.

## Concept

Isaac Sim is built around USD stages. The UI is not just an editor; it is a live view into a scene graph that can later be created, modified, and tested from Python.

Key terms:

- Stage: the whole USD scene
- Prim: an object or node in the stage
- Xform: a transformable prim
- World: the simulation context
- Viewport: camera view into the stage
- Asset Browser: source of reusable environment and robot assets

## Demo

Open a sample environment, add a cube, move it, enable physics, press Play, stop, save, and reload.

## Exercise

Create a minimal scene manually:

- ground plane
- two boxes
- one light
- one camera
- one robot placeholder cube named `amr_placeholder`

Save it under `isaac/scenes/orientation_stage.usd`.

## Review

Answer these after the exercise:

- What changed when Play was pressed?
- Which properties affected physics?
- Which properties affected only visualization?
- Which objects appeared in the stage tree?

## Connection

Gazebo worlds mix model placement, physics, plugins, and sensors in SDF. Isaac Sim exposes similar concepts through USD prims, properties, schemas, and extensions.

