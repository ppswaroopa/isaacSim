# Sprint 7: OmniGraph

## Objective

Understand OmniGraph well enough to read, debug, and create ROS/sensor data flows.

## Commands

```bash
mkdir -p runs/sprint-07
```

## Why

Many Isaac Sim examples use OmniGraph. You do not need to love visual programming, but you do need to read it confidently.

## Concept

OmniGraph is a node graph system for execution and data flow. In robotics workflows, it often connects simulation ticks, sensors, render products, and ROS publishers.

Focus on:

- execution nodes
- data connections
- sensor nodes
- ROS 2 publisher/subscriber nodes
- graph timing
- play-state dependency

## Demo

Open an Isaac ROS 2 example graph and trace how camera data becomes a ROS topic.

## Exercise

Build:

```text
Camera -> image processing or annotator -> ROS 2 publisher
```

Then document the graph with a screenshot and a short explanation in `runs/sprint-07/omnigraph_camera_pipeline.md`.

## Review

Prefer Python for repeatable construction and OmniGraph for pipelines that Isaac examples and extensions naturally express as graphs.

## Connection

OmniGraph can feel like Gazebo plugins plus ROS node wiring plus launch composition. Treat it as inspectable infrastructure for sensor and bridge behavior.

