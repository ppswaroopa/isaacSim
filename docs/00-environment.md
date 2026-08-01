# Sprint 0: Cloud Environment

## Objective

Create a reusable vast.ai development environment for Isaac Sim before studying Isaac Sim itself.

## Commands

Check the host:

```bash
chmod +x scripts/*.sh
./scripts/check_cloud_env.sh
```

Start Isaac Sim headless with WebRTC:

```bash
ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

Use explicit public IP if auto-detection is wrong:

```bash
PUBLIC_IP=<vast_public_ip> ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

Open a shell in the running container:

```bash
docker exec -it isaac-sim-webrtc bash
```

Stop the container:

```bash
docker stop isaac-sim-webrtc
docker rm isaac-sim-webrtc
```

## Required Ports

- `49100/TCP` - WebRTC signaling
- `47998/UDP` - WebRTC media stream
- `8011/TCP` - document actual vast.ai image service after inspection; common uses are web IDE, Jupyter, or a custom service

If streaming gives a black screen, confirm both TCP `49100` and UDP `47998` are open. Opening TCP only is not enough for WebRTC media.

## Environment Checklist

- GPU visible through `nvidia-smi`
- NVIDIA driver loaded
- Docker installed
- NVIDIA container runtime available
- Enough disk for Isaac Sim image, cache, assets, logs, and generated data
- Public IP known
- WebRTC client can connect
- Git identity configured
- Workspace persists across container restarts

## Why

Isaac Sim is heavy. A disposable GPU VM is excellent for learning, but only if the environment can be rebuilt. This sprint prevents wasted time later by turning setup into a runbook.

## Concept

Run Isaac Sim as a GPU container on the cloud host. Use headless rendering and stream the UI through WebRTC. Keep source files, notes, and artifacts outside the container so they survive container replacement.

## Demo

Launch Isaac Sim headless, connect from the WebRTC client, open an empty stage, and save a screenshot into `runs/`.

## Exercise

Create `runs/sprint-00/notes.md` after the first successful session with:

- vast.ai instance type
- Ubuntu version
- GPU and driver
- Docker version
- Isaac Sim image tag
- public IP behavior
- which service, if any, uses `8011/TCP`
- exact launch command that worked

## Review

Prefer container-first on cloud machines. Use a standalone install only if Docker or NVIDIA runtime support is blocked.

## Connection

In Gazebo, the simulator usually runs as a local desktop process. In Isaac Sim cloud workflows, the simulator is often a remote GPU service, so launch, ports, persistence, and streaming become part of the robotics workflow.
