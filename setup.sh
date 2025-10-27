#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -d ".venv" ]; then
  python3 -m venv .venv
fi
. .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt || python -m pip install ansible ansible-lint yamllint pre-commit
git init || true
pre-commit install || true
mkdir -p inventories roles
echo "Setup complete. Activate with: source .venv/bin/activate"