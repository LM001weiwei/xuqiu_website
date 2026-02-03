#!/usr/bin/env bash
set -euo pipefail

# One-click preview for macOS / Linux
# Usage: bash ./scripts/preview.sh
# This script will:
#  - install mkdocs and mkdocs-material if missing
#  - build the static site into `public/`
#  - start a simple HTTP server at http://127.0.0.1:8000

# Move to repo root
cd "$(dirname "$0")/.." || exit 1

echo "Installing/upgrading mkdocs and mkdocs-material (if needed)..."
python -m pip install --upgrade pip
pip install mkdocs mkdocs-material

echo "Building site to public/ ..."
mkdocs build -d public

echo "Serving public/ at http://127.0.0.1:8000 (Press Ctrl+C to stop)"
python -m http.server 8000 --directory public --bind 127.0.0.1
