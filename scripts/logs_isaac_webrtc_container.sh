#!/usr/bin/env bash
set -euo pipefail

NAME="${ISAAC_CONTAINER_NAME:-isaac-sim-webrtc}"

if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  docker logs -f "$NAME"
else
  echo "No container named $NAME"
fi
