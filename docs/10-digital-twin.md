# Sprint 10: Digital Twin

## Objective

Build a useful digital twin of an industrial AMR workflow.

## Commands

```bash
mkdir -p runs/sprint-10 assets/maps assets/robots
```

## Why

The end goal is not an Isaac demo. The end goal is a simulated AMR that lets you test navigation, perception, mission behavior, and integration risks before touching hardware.

## Concept

Model the AMR at the fidelity needed for engineering decisions:

- differential drive behavior
- LiDAR placement and scan behavior
- camera placement and calibration
- robot footprint
- payload or load constraints if relevant
- mission execution
- battery state approximation
- logging
- repeatable warehouse scenarios

## Demo

Run a warehouse mission:

```text
spawn robot -> localize -> receive mission -> navigate -> avoid obstacle -> log result
```

## Exercise

Create a portfolio run with:

- warehouse scene
- robot model
- ROS 2 bridge
- Nav2 mission
- dynamic obstacles
- synthetic dataset sample
- logs
- short video
- README explaining how to reproduce it

## Review

The digital twin is complete when it can answer a real engineering question about your AMR stack.

## Connection

This is the bridge from simulation learning to production robotics: controlled test worlds, repeatable failures, sensor validation, and software behavior before field deployment.

