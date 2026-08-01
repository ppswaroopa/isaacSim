#!/usr/bin/env bash
set -euo pipefail

echo "== System =="
uname -a || true
lsb_release -a 2>/dev/null || cat /etc/os-release || true

echo
echo "== GPU =="
if command -v nvidia-smi >/dev/null 2>&1; then
  nvidia-smi
else
  echo "nvidia-smi not found"
fi

echo
echo "== Docker =="
if command -v docker >/dev/null 2>&1; then
  docker --version
  docker info --format 'Runtimes: {{json .Runtimes}}' 2>/dev/null || true
else
  echo "docker not found"
fi

echo
echo "== NVIDIA Container Runtime Smoke Test =="
if command -v docker >/dev/null 2>&1; then
  if docker run --rm --gpus all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi; then
    echo "GPU container mode: --gpus all"
  else
    echo
    echo "--gpus all failed; trying legacy runtime mode"
    docker run --rm --runtime=nvidia -e NVIDIA_VISIBLE_DEVICES=all nvidia/cuda:12.4.1-base-ubuntu22.04 nvidia-smi || true
  fi
else
  echo "skipped: docker not found"
fi

echo
echo "== Disk =="
df -h .

echo
echo "== Memory =="
free -h || true

echo
echo "== Listening Ports =="
if command -v ss >/dev/null 2>&1; then
  ss -tulpn | grep -E '(:49100|:47998|:8011)' || echo "No matching listeners yet"
else
  echo "ss not found"
fi

echo
echo "== Public IP =="
if command -v curl >/dev/null 2>&1; then
  curl -fsS ifconfig.me || true
  echo
else
  echo "curl not found"
fi
