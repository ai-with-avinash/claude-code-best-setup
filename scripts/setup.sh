#!/bin/bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
  uv sync
else
  uv add "$@"
fi
