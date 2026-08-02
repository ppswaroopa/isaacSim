# ROS 2 Source Packages

For CAD-to-robot workflows, create a robot description package here.

Typical package shape:

```text
<robot>_description/
  urdf/
    <robot>.urdf.xacro
  meshes/
    visual/
    collision/
  rviz/
  launch/
```

Keep URDF/xacro as the robot-description source of truth. Isaac Sim can import that description into USD for simulation.

