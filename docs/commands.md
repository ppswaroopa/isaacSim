# Commands

Keep this file short and useful. Add commands only after they work.

## Environment

```bash
chmod +x scripts/*.sh
```

```bash
./scripts/check_cloud_env.sh
```

```bash
ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

```bash
./scripts/logs_isaac_webrtc_container.sh
```

```bash
PUBLIC_IP=<vast_public_ip> ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

When using vast.ai, check the instance page for external port mappings. The WebRTC client should connect to the public/external signaling port, which may not be `49100` even though Isaac Sim uses `49100` internally.

Stop Isaac Sim:

```bash
./scripts/stop_isaac_webrtc_container.sh
```

Run attached instead of detached for debugging:

```bash
ISAAC_DETACH=0 ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

Use a custom persistent cache location:

```bash
ISAAC_CACHE_DIR=/mnt/fast/isaac-cache ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

Use a custom container user if the default `1234:1234` cannot write to a mounted workspace:

```bash
ISAAC_CONTAINER_USER=0:0 ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

## URDF and CAD

Check a URDF before Isaac import:

```bash
./scripts/check_urdf_for_isaac.sh isaac/models/<robot>.urdf
```

Create CAD/mesh folders:

```bash
mkdir -p assets/cad assets/meshes/visual assets/meshes/collision isaac/models isaac/imported
```

## Docker

```bash
docker ps
docker logs -f isaac-sim-webrtc
docker exec -it isaac-sim-webrtc bash
docker stop isaac-sim-webrtc
```

Check Docker GPU access:

```bash
docker info | grep -i runtime
docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi
```

Repair missing NVIDIA Container Toolkit on Ubuntu:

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

## ROS 2

```bash
source /opt/ros/humble/setup.bash
ros2 topic list
ros2 topic hz /scan
ros2 topic echo /clock
ros2 run tf2_tools view_frames
```

## Isaac Sim References

- Download: https://docs.isaacsim.omniverse.nvidia.com/latest/installation/download.html
- Livestream/WebRTC: https://docs.isaacsim.omniverse.nvidia.com/latest/installation/manual_livestream_clients.html
- ROS 2 bridge setup: https://docs.isaacsim.omniverse.nvidia.com/latest/installation/install_ros.html
