#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 path/to/robot.urdf"
  exit 2
fi

URDF_PATH="$1"

if [[ ! -f "$URDF_PATH" ]]; then
  echo "URDF not found: $URDF_PATH"
  exit 2
fi

echo "== File =="
echo "$URDF_PATH"

echo
echo "== First lines =="
head -n 5 "$URDF_PATH"

if head -n 20 "$URDF_PATH" | grep -qiE '<!doctype html|<html|github'; then
  echo
  echo "Looks like HTML, not URDF. Use a raw download URL."
  exit 1
fi

echo
echo "== XML parse =="
python3 - "$URDF_PATH" <<'PY'
import sys
import xml.etree.ElementTree as ET

ET.parse(sys.argv[1])
print("URDF XML is well formed")
PY

echo
echo "== Unresolved substitutions =="
if grep -n '\$(' "$URDF_PATH"; then
  echo
  echo "Resolve these before importing directly into Isaac Sim."
  exit 1
else
  echo "None found"
fi

echo
echo "URDF is ready for the next Isaac import check."

