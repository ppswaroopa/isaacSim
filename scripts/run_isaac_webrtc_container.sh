#!/usr/bin/env bash
set -euo pipefail

IMAGE="${ISAAC_SIM_IMAGE:-nvcr.io/nvidia/isaac-sim:6.0.1}"
NAME="${ISAAC_CONTAINER_NAME:-isaac-sim-webrtc}"
SIGNAL_PORT="${SIGNAL_PORT:-49100}"
STREAM_PORT="${STREAM_PORT:-47998}"
WORKSPACE_DIR="${WORKSPACE_DIR:-$PWD}"
ISAAC_EXTRA_ARGS="${ISAAC_EXTRA_ARGS:-}"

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

if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "Container '$NAME' already exists. Stop/remove it first if you want a fresh launch:"
  echo "  docker stop $NAME && docker rm $NAME"
  exit 2
fi

echo "Starting Isaac Sim WebRTC container"
echo "  image:       $IMAGE"
echo "  container:   $NAME"
echo "  public ip:   $PUBLIC_IP"
echo "  signal port: $SIGNAL_PORT/tcp"
echo "  stream port: $STREAM_PORT/udp"
echo "  workspace:   $WORKSPACE_DIR"

docker run \
  --name "$NAME" \
  --gpus all \
  --network host \
  --entrypoint bash \
  -e ACCEPT_EULA=Y \
  -e PRIVACY_CONSENT=Y \
  -v "$WORKSPACE_DIR:/workspace" \
  "$IMAGE" \
  -lc "./runheadless.sh --/exts/omni.kit.livestream.app/primaryStream/publicIp=$PUBLIC_IP --/exts/omni.kit.livestream.app/primaryStream/signalPort=$SIGNAL_PORT --/exts/omni.kit.livestream.app/primaryStream/streamPort=$STREAM_PORT $ISAAC_EXTRA_ARGS"

