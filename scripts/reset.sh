#!/bin/bash
set -euo pipefail

echo "Cleaning project state..."

find . -type d -name "__pycache__" -exec rm -rf {} +
find . -type f -name "*.pyc" -delete

rm -rf .pytest_cache
rm -rf tmp/ build/ dist/

echo "Reset complete."
