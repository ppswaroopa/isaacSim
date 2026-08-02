#!/usr/bin/env bash
set -euo pipefail

IMAGE="${ISAAC_SIM_IMAGE:-nvcr.io/nvidia/isaac-sim:6.0.1}"
NAME="${ISAAC_CONTAINER_NAME:-isaac-sim-webrtc}"
SIGNAL_PORT="${SIGNAL_PORT:-49100}"
STREAM_PORT="${STREAM_PORT:-47998}"
WORKSPACE_DIR="${WORKSPACE_DIR:-$PWD}"
CACHE_DIR="${ISAAC_CACHE_DIR:-$WORKSPACE_DIR/.cache/isaac-sim}"
ISAAC_EXTRA_ARGS="${ISAAC_EXTRA_ARGS:-}"
ISAAC_GPU_MODE="${ISAAC_GPU_MODE:-gpus}"
ISAAC_DETACH="${ISAAC_DETACH:-1}"
ISAAC_CONTAINER_USER="${ISAAC_CONTAINER_USER:-1234:1234}"

if [[ "${ACCEPT_EULA:-}" != "Y" ]]; then
  echo "Set ACCEPT_EULA=Y after reviewing NVIDIA Isaac Sim container terms."
  exit 2
fi

if [[ -z "${PUBLIC_IP:-}" ]]; then
  if command -v curl >/dev/null 2>&1; then
    PUBLIC_IP="$(curl -fsS ifconfig.me)"
  else
    echo "Set PUBLIC_IP=<vast_public_ip> because curl is unavailable."
    exit 2
  fi
fi

mkdir -p \
  "$CACHE_DIR/cache/main" \
  "$CACHE_DIR/cache/computecache" \
  "$CACHE_DIR/config" \
  "$CACHE_DIR/data" \
  "$CACHE_DIR/logs" \
  "$CACHE_DIR/pkg"

if command -v chown >/dev/null 2>&1; then
  chown -R "$ISAAC_CONTAINER_USER" "$CACHE_DIR" 2>/dev/null || true
fi

if docker ps --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "Container '$NAME' is already running."
  echo "Reconnect with the WebRTC client or stop it with:"
  echo "  ./scripts/stop_isaac_webrtc_container.sh"
  exit 2
fi

if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "Removing stale stopped container '$NAME'"
  docker rm "$NAME" >/dev/null
fi

echo "Starting Isaac Sim WebRTC container"
echo "  image:       $IMAGE"
echo "  container:   $NAME"
echo "  public ip:   $PUBLIC_IP"
echo "  signal port: $SIGNAL_PORT/tcp"
echo "  stream port: $STREAM_PORT/udp"
echo "  workspace:   $WORKSPACE_DIR"
echo "  cache dir:   $CACHE_DIR"
echo "  gpu mode:    $ISAAC_GPU_MODE"
echo "  detached:    $ISAAC_DETACH"
echo "  user:        $ISAAC_CONTAINER_USER"

GPU_ARGS=(--gpus all)
if [[ "$ISAAC_GPU_MODE" == "runtime" ]]; then
  GPU_ARGS=(--runtime=nvidia -e NVIDIA_VISIBLE_DEVICES=all)
fi

RUN_ARGS=(--rm)
if [[ "$ISAAC_DETACH" == "1" ]]; then
  RUN_ARGS=(-d --rm)
fi

docker run \
  "${RUN_ARGS[@]}" \
  --name "$NAME" \
  "${GPU_ARGS[@]}" \
  --network host \
  --shm-size=8g \
  --ulimit memlock=-1 \
  --ulimit stack=67108864 \
  --entrypoint bash \
  -e ACCEPT_EULA=Y \
  -e PRIVACY_CONSENT=Y \
  -e ISAACSIM_HOST="$PUBLIC_IP" \
  -e ISAACSIM_SIGNAL_PORT="$SIGNAL_PORT" \
  -e ISAACSIM_STREAM_PORT="$STREAM_PORT" \
  -v "$WORKSPACE_DIR:/workspace" \
  -v "$CACHE_DIR/cache/main:/isaac-sim/.cache:rw" \
  -v "$CACHE_DIR/cache/computecache:/isaac-sim/.nv/ComputeCache:rw" \
  -v "$CACHE_DIR/logs:/isaac-sim/.nvidia-omniverse/logs:rw" \
  -v "$CACHE_DIR/config:/isaac-sim/.nvidia-omniverse/config:rw" \
  -v "$CACHE_DIR/data:/isaac-sim/.local/share/ov/data:rw" \
  -v "$CACHE_DIR/pkg:/isaac-sim/.local/share/ov/pkg:rw" \
  -u "$ISAAC_CONTAINER_USER" \
  "$IMAGE" \
  -lc "./runheadless.sh --/exts/omni.kit.livestream.app/primaryStream/publicIp=$PUBLIC_IP --/exts/omni.kit.livestream.app/primaryStream/signalPort=$SIGNAL_PORT --/exts/omni.kit.livestream.app/primaryStream/streamPort=$STREAM_PORT $ISAAC_EXTRA_ARGS"

if [[ "$ISAAC_DETACH" == "1" ]]; then
  echo
  echo "Isaac Sim is starting in the background."
  echo "Follow startup logs:"
  echo "  docker logs -f $NAME"
  echo
  echo "Wait for:"
  echo "  Isaac Sim Full Streaming App is loaded"
  echo "  app ready"
fi
