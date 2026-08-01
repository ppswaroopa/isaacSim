# Isaac Sim Learning Plan

## Goal

Become proficient in NVIDIA Isaac Sim as a robotics software engineer, with emphasis on simulation for industrial mobile robots, ROS 2 integration, perception, and digital twins rather than reinforcement learning.

Current background:

* Strong ROS1 experience
* Good ROS2 development experience
* Industrial AMR navigation
* Navigation2 familiarity
* Docker
* Linux
* Computer vision/OpenCV
* MQTT
* Production robotics software

Therefore the learning path should **skip beginner robotics concepts** and focus on Isaac-specific workflows.

---

# Learning Philosophy

The goal is **not** to memorize Isaac Sim features.

The goal is to answer:

> "How would I build my existing robotics software inside Isaac Sim?"

Every topic should eventually relate back to:

* mobile robots
* ROS2
* perception
* navigation
* simulation
* testing

---

# Stage 0 — Environment

Objective:

Have a reusable cloud development environment.

Deliverables

* Isaac Sim installed
* VSCode Remote SSH
* GPU streaming working
* Git configured
* Workspace structure
* Snapshot/documentation so the environment can be recreated

This stage is infrastructure only.

Do not study Isaac Sim here.

---

# Stage 1 — Orientation

Objective:

Become comfortable with Isaac Sim.

Topics

* UI
* Viewports
* USD Stage
* Prims
* World
* Physics
* Asset Browser

Exercises

Open environments.

Move objects.

Change physics.

Save and reload scenes.

Completion criteria

Able to navigate the UI without documentation.

---

# Stage 2 — USD Fundamentals

Objective

Understand how Isaac stores worlds.

Topics

* USD
* References
* Layers
* Prims
* Transforms
* Hierarchy

Exercises

Create

Warehouse

Robot

Boxes

Lights

Camera

using proper hierarchy.

Completion

Understand how a scene is represented.

---

# Stage 3 — Robot Import

Objective

Bring robots into Isaac.

Topics

* URDF Importer
* Articulations
* Joints
* Collision meshes
* Visual meshes
* Physics tuning

Exercises

Import

* Turtlebot
* Husky
* Differential robot

Completion

Robot drives correctly.

---

# Stage 4 — Sensors

Objective

Learn Isaac sensors.

Topics

Camera

Depth

LiDAR

IMU

RTX Sensors

Exercises

Spawn sensors.

Visualize output.

Save images.

Publish point clouds.

Completion

Understand Isaac sensor pipeline.

---

# Stage 5 — ROS2 Bridge

Objective

Integrate with ROS2.

Topics

ROS2 Bridge

Clock

TF

Topics

Services

Actions

QoS

Exercises

Publish cmd_vel.

Subscribe to LaserScan.

Publish camera.

Visualize in RViz.

Completion

Isaac behaves like a ROS robot.

---

# Stage 6 — Python API

Objective

Stop relying on the UI.

Topics

SimulationApp

World

Scene

Articulation

DynamicControl

Exercises

Spawn cubes.

Spawn robot.

Move robot.

Reset simulation.

Capture images.

Completion

Everything repeatable through Python.

---

# Stage 7 — OmniGraph

Objective

Understand Isaac's visual programming.

Topics

Nodes

Execution

Data Flow

ROS Nodes

Sensors

Exercises

Build

Camera

→ Detection

→ ROS Publisher

Completion

Comfortable reading OmniGraphs.

---

# Stage 8 — Navigation

Objective

Simulate an autonomous mobile robot.

Topics

Nav2

Maps

Occupancy Grid

Localization

Planning

Exercises

Warehouse simulation.

Drive between goals.

Completion

Robot autonomously navigates.

---

# Stage 9 — Perception

Objective

Vision pipeline.

Topics

Segmentation

Bounding Boxes

Synthetic Data

RTX Rendering

Exercises

Dataset generation.

Completion

Generate training datasets.

---

# Stage 10 — Digital Twin

Objective

Simulate a real robot.

Exercises

Recreate your industrial AMR.

Components

Differential drive

LiDAR

Camera

Navigation

ROS2 Bridge

Completion

Digital twin.

---

# Stage 11 — Isaac Lab (Optional)

Only after mastering Isaac Sim.

Topics

RL

Policies

Domain Randomization

Sim-to-Real

---

# Final Portfolio Project

Industrial Warehouse AMR

Requirements

Warehouse

Robot

Forklift obstacles

Dynamic humans

LiDAR

RGB Camera

ROS2

Navigation2

Mission execution

Battery simulation

Synthetic dataset generation

Logging

Documentation

Video demo

GitHub repository

---

# Agent Responsibilities

The mentor agent should:

## DO

Teach incrementally.

Never skip conceptual explanations.

Explain how Isaac differs from Gazebo.

Compare concepts with ROS.

Provide exercises.

Review code.

Suggest improvements.

Keep focus on robotics.

Relate concepts back to industrial AMRs.

---

## DO NOT

Spend time on reinforcement learning until requested.

Dive into Omniverse rendering internals unless necessary.

Teach generic Python.

Teach generic ROS concepts already known.

Jump ahead without completing prerequisites.

---

# Preferred Learning Style

Each lesson should follow:

## 1. Why

Explain why the feature exists.

---

## 2. Concept

Explain the architecture.

---

## 3. Demo

Small runnable example.

---

## 4. Exercise

Something to implement independently.

---

## 5. Review

Discuss tradeoffs and alternatives.

---

## 6. Connection

Relate it back to

* Gazebo
* ROS2
* Industrial robotics
* Real robots
