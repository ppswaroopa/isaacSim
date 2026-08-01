# Isaac Sim Learning Journey

Industrial AMR-focused Isaac Sim learning workspace.

This repo is organized around project sprints. Each sprint should leave behind:

- a working artifact
- a short command log
- concise notes in `docs/`
- gotchas discovered during the session
- a connection back to Gazebo, ROS 2, and real robots

## Start Here

1. Read `docs/00-environment.md`.
2. On the vast.ai Ubuntu 22.04 instance, make the helper scripts executable:

   ```bash
   chmod +x scripts/*.sh
   ```

3. Run the environment check:

   ```bash
   ./scripts/check_cloud_env.sh
   ```

4. Start Isaac Sim headless WebRTC:

   ```bash
   ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
   ```

5. Watch startup logs:

   ```bash
   ./scripts/logs_isaac_webrtc_container.sh
   ```

6. Connect with the Isaac Sim WebRTC Streaming Client using the public IP and mapped public signaling port from vast.ai.
7. Stop Isaac Sim when finished:

   ```bash
   ./scripts/stop_isaac_webrtc_container.sh
   ```

8. Work through the docs in order.

The handbook index is `docs/README.md`. For each real work session, copy `runs/session-template.md` into the matching `runs/sprint-XX/` folder.

## Repository Layout

- `docs/` - the living handbook
- `isaac/` - Isaac Sim scripts, scenes, USD experiments, and extension work
- `ros2_ws/` - ROS 2 workspace for robot descriptions, launch files, Nav2, and bridge tests
- `assets/` - robot models, maps, imported USD files, and generated datasets
- `runs/` - logs, screenshots, videos, and experiment outputs
- `scripts/` - repeatable environment and launch helpers

The launcher starts Isaac Sim detached by default, uses disposable containers, and persists repo-local caches under `.cache/isaac-sim/`. The cache directory is ignored by Git.

## Learning Rule

Do not just learn features. For every topic, answer:

> How would I build my existing industrial AMR software inside Isaac Sim?
