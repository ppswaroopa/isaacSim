# Gotchas

Capture issues immediately. Future you will be grateful.

## Cloud and Streaming

- WebRTC needs `49100/TCP` and `47998/UDP`. A TCP-only firewall setup can connect partially and still show a black screen.
- On vast.ai, internal ports can be exposed as different public external ports. Use the external port numbers from the vast.ai instance page when connecting from the WebRTC client.
- The public IP passed to Isaac Sim must match the IP used by the WebRTC client.
- First launch can be slow because shader caches warm up.
- Persist Isaac/Omniverse caches outside the container. This repo uses `.cache/isaac-sim/` for that.
- Start Isaac Sim detached on remote machines. If SSH drops while an attached `docker run` is starting, the Docker client can be interrupted.
- If startup loops forever on `await_viewport: waiting for viewport handle`, use the official-style container shape: `/isaac-sim` cache mounts, `-u 1234:1234`, `--shm-size=8g`, and the memlock/stack ulimits.
- Keep repo files outside disposable containers.

## NVIDIA Container Runtime

Symptom:

```text
docker: Error response from daemon: could not select device driver "" with capabilities: [[gpu]]
```

or:

```text
exec: "nvidia-container-runtime": executable file not found in $PATH
```

Meaning:

- `nvidia-smi` can work on the host while Docker still cannot access the GPU.
- `docker info` may list the `nvidia` runtime even when the actual `nvidia-container-runtime` binary is missing.
- The fix is to install NVIDIA Container Toolkit and reconfigure Docker.

Fix as root on Ubuntu:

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

Verify:

```bash
which nvidia-container-runtime
which nvidia-ctk
docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
```

Source: NVIDIA Container Toolkit install guide, https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html

## ROS 2 Bridge

- ROS 2 publishers and subscribers may only become active while simulation is playing.
- QoS mismatches can look like missing data.
- Check `/clock` before debugging Nav2 timing.
- Keep `ROS_DOMAIN_ID` consistent across terminals and containers.

## Robot Physics

- Visual meshes are not collision meshes.
- Bad inertia or mass values can cause jitter.
- Wheel joint axes and wheel radius must be checked before blaming controllers.
- Differential drive behavior should be tested before adding Nav2.

## URDF and CAD Import

- GitHub `/blob/` URLs download HTML pages, not raw URDF files. Use `raw.githubusercontent.com` or the browser Raw button.
- Isaac URDF import expects concrete values. Resolve xacro and ROS substitutions such as `$(optenv ...)` before direct import.
- STEP/CAD is not a robot description. Split CAD into links, export visual/collision meshes, then define joints and frames in URDF/xacro.
- Use direct CAD-to-USD conversion for static environments and fixtures. Use URDF/xacro-to-USD for robots that need ROS 2 frames and joints.

## Documentation Habit

When something breaks, add:

- command
- expected result
- actual result
- fix or workaround
- link to source if applicable
