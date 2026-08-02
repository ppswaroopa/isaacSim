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

Follow startup logs:

```bash
./scripts/logs_isaac_webrtc_container.sh
```

Wait for:

```text
Isaac Sim Full Streaming App is loaded
app ready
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
./scripts/stop_isaac_webrtc_container.sh
```

The launcher starts detached by default so SSH disconnects do not interrupt startup. It also uses `--rm`, so containers are disposable. Isaac/Omniverse caches persist under `.cache/isaac-sim/` to reduce cold-start cost after the first successful run.

The launcher follows NVIDIA's cloud/container pattern:

- cache/config/data/log mounts target `/isaac-sim/...`
- container user defaults to `1234:1234`
- Docker gets `--shm-size=8g`, `--ulimit memlock=-1`, and `--ulimit stack=67108864`
- livestream public IP, signaling port, and stream port are passed to `runheadless.sh`

## Required Ports

- `49100/TCP` - WebRTC signaling
- `47998/UDP` - WebRTC media stream
- `8011/TCP` - document actual vast.ai image service after inspection; common uses are web IDE, Jupyter, or a custom service

Important vast.ai detail: the container/internal ports may be mapped to different public external ports. Use the public port numbers shown on the vast.ai instance page in the WebRTC client, not blindly the internal defaults.

If streaming gives a black screen, confirm both TCP signaling and UDP media ports are open and mapped. Opening TCP only is not enough for WebRTC media.

## Environment Checklist

- GPU visible through `nvidia-smi`
- NVIDIA driver loaded
- Docker installed
- NVIDIA container runtime available and verified from inside Docker
- Enough disk for Isaac Sim image, cache, assets, logs, and generated data
- Isaac/Omniverse caches persisting under `.cache/isaac-sim/`
- Public IP known
- WebRTC client can connect
- Git identity configured
- Workspace persists across container restarts

## NVIDIA Container Runtime Repair

If `nvidia-smi` works on the host but the Docker smoke test fails with:

```text
could not select device driver "" with capabilities: [[gpu]]
```

or:

```text
exec: "nvidia-container-runtime": executable file not found in $PATH
```

install and configure NVIDIA Container Toolkit:

```bash
apt-get update
apt-get install -y curl gnupg2

curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey \
  | gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg

curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list \
  | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' \
  | tee /etc/apt/sources.list.d/nvidia-container-toolkit.list

apt-get update
apt-get install -y nvidia-container-toolkit
nvidia-ctk runtime configure --runtime=docker
systemctl restart docker || service docker restart
```

Then verify:

```bash
docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
```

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
- vast.ai internal-to-external port mapping
- which service, if any, uses `8011/TCP`
- exact launch command that worked

## Review

Prefer container-first on cloud machines. Use a standalone install only if Docker or NVIDIA runtime support is blocked.

## Connection

In Gazebo, the simulator usually runs as a local desktop process. In Isaac Sim cloud workflows, the simulator is often a remote GPU service, so launch, ports, persistence, and streaming become part of the robotics workflow.
