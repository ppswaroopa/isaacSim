# Sprint 3A: CAD to URDF to USD Workflow

## Objective

Turn STEP/CAD inputs into a robot description that works in ROS 2 and imports cleanly into Isaac Sim as USD.

## Source of Truth

Use this split:

- STEP/CAD files are the mechanical source.
- URDF/xacro is the robot kinematic and ROS integration source.
- USD is the Isaac Sim runtime asset.

Do not treat USD as a replacement for URDF when the robot still needs ROS 2 frames, joints, sensors, Nav2, and real-robot parity.

## Commands

Suggested folders:

```bash
mkdir -p assets/cad assets/meshes/visual assets/meshes/collision isaac/models isaac/imported
```

Validate that a downloaded URDF is XML, not a GitHub HTML page:

```bash
./scripts/check_urdf_for_isaac.sh isaac/models/<robot>.urdf
```

Find unresolved ROS substitutions before Isaac import:

```bash
grep -n '\$(' isaac/models/<robot>.urdf
```

## Why

Your Gazebo workflow already had the right idea: convert CAD into simulator-friendly meshes, write a URDF, connect it to the navigation stack, and test behavior. Isaac Sim changes the final runtime format to USD, but the robot-description discipline remains the same.

## Concept

There are two different pipelines:

```text
Static environment:
STEP/CAD -> USD -> Isaac scene
```

```text
Robot:
STEP/CAD -> visual meshes + collision meshes -> URDF/xacro -> Isaac URDF importer -> USD
```

For a robot, avoid importing one monolithic STEP file and calling it done. Split the CAD by physical links:

- `base_link`
- left/right wheel links
- caster links if modeled
- sensor mounts
- LiDAR link
- camera link
- IMU link

Then define joints and frames in URDF/xacro.

## Mesh Rules

Use separate visual and collision meshes.

Visual meshes:

- use DAE, OBJ, STL, or USD depending on your toolchain
- can preserve appearance and detail
- should be decimated enough to load comfortably

Collision meshes:

- prefer simple primitives where possible
- use simplified STL/convex meshes only where needed
- should not be the full detailed CAD mesh

Bad collision meshes cause jitter, slow simulation, and unstable contacts.

## URDF Rules

Minimum mobile robot structure:

```text
base_link
base_footprint
left_wheel_link
right_wheel_link
lidar_link
camera_link
imu_link
```

Minimum joint types:

- fixed joints for sensors and rigid mounts
- continuous or revolute joints for wheels
- avoid closed kinematic loops unless you know the importer supports your case

Include:

- inertial values for each moving link
- realistic wheel radius and separation
- clean frame names
- package-relative mesh paths for ROS
- file paths Isaac can resolve during import

## Isaac Sim Import

Use Isaac's URDF importer to convert the robot to USD. In the importer:

- set a writable USD output directory, for example `/workspace/isaac/imported`
- verify mesh paths resolve
- import with visual and collision behavior intentionally chosen
- inspect warnings in the Output Log
- save the generated USD as the Isaac runtime asset

If importing static CAD directly, use Omniverse CAD Converter to convert STEP/IGES and other CAD formats to USD. Use direct CAD-to-USD for environments, fixtures, racks, and static machine geometry, not as the only robot definition.

Official references:

- Omniverse CAD Converter: https://docs.omniverse.nvidia.com/extensions/latest/ext_cad-converter/manual.html
- Isaac Sim URDF import tutorial: https://docs.isaacsim.omniverse.nvidia.com/latest/importer_exporter/import_urdf.html
- Isaac Sim URDF importer extension: https://docs.isaacsim.omniverse.nvidia.com/latest/importer_exporter/ext_isaacsim_asset_importer_urdf.html

## Demo

Use the Husky exercise as the first robot-description cleanup:

1. Download raw URDF, not GitHub HTML.
2. Remove unresolved `$(optenv ...)` substitutions.
3. Fix write permissions for the output directory.
4. Import into Isaac.
5. Inspect warnings about wheel stiffness/damping.

## Exercise

For your own AMR CAD:

1. Place original STEP files in `assets/cad/<robot_name>/`.
2. Export visual meshes per link into `assets/meshes/visual/<robot_name>/`.
3. Export simplified collision meshes into `assets/meshes/collision/<robot_name>/`.
4. Create a URDF/xacro in a ROS 2 description package.
5. Validate it in ROS 2 tooling.
6. Import it into Isaac as USD.
7. Save the final imported USD under `isaac/imported/<robot_name>/`.

## Review

Before moving to Nav2, answer:

- Are all robot links separated correctly?
- Are wheel joint axes correct?
- Does the robot scale match meters?
- Are collision meshes simple?
- Are sensor frames named like the real robot?
- Can the same URDF support ROS 2 visualization and Isaac import?

## Connection

Gazebo and Isaac both need clean robot descriptions. Gazebo consumes URDF/SDF directly at runtime. Isaac converts URDF into USD, but the URDF remains the best bridge back to ROS 2, Nav2, TF, and real robot software.
