# Sprint 9: Perception

## Objective

Generate useful synthetic perception data from the warehouse AMR scenario.

## Commands

```bash
mkdir -p assets/datasets runs/sprint-09
```

## Why

Isaac Sim can produce labeled data that is difficult, expensive, or unsafe to collect on a real robot.

## Concept

Focus on practical AMR perception:

- RGB images
- depth images
- semantic segmentation
- bounding boxes
- object classes
- camera calibration
- lighting variation
- object placement variation

## Demo

Generate a small dataset with boxes, racks, forklift obstacles, and humans or human placeholders.

## Exercise

Create a dataset sample under `assets/datasets/warehouse-v0/` with:

- images
- labels
- sensor settings
- class list
- generation command

## Review

Synthetic data is useful only if labels, camera model, scale, and scene variation match the downstream perception task.

## Connection

This extends your OpenCV and production perception experience into controlled data generation and regression testing.

