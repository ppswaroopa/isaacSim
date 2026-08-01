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
PUBLIC_IP=<vast_public_ip> ACCEPT_EULA=Y ./scripts/run_isaac_webrtc_container.sh
```

## Docker

```bash
docker ps
docker logs -f isaac-sim-webrtc
docker exec -it isaac-sim-webrtc bash
docker stop isaac-sim-webrtc
docker rm isaac-sim-webrtc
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
