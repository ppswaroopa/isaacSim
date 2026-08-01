#!/usr/bin/env bash
set -euo pipefail

NAME="${ISAAC_CONTAINER_NAME:-isaac-sim-webrtc}"

if docker ps --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "Stopping $NAME"
  docker stop "$NAME"
else
  echo "No running container named $NAME"
fi

if docker ps -a --format '{{.Names}}' | grep -qx "$NAME"; then
  echo "Removing stopped container $NAME"
  docker rm "$NAME" >/dev/null
fi
