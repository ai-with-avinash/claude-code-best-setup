#!/bin/bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
  python main.py
else
  python "$@"
fi
