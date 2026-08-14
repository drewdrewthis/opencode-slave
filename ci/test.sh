#!/usr/bin/env bash
# Green gate: detect and run the repo's test suite. No suite = red.
set -euo pipefail
cd "$(dirname "$0")/.."

ran=0

if [ -f package.json ] && node -e 'process.exit(require("./package.json").scripts?.test ? 0 : 1)'; then
  echo "==> npm test"
  npm ci
  npm test
  ran=1
fi

if [ -f pyproject.toml ] || [ -d tests ]; then
  echo "==> pytest"
  pip install -q pytest
  [ -f pyproject.toml ] && pip install -q -e . 2>/dev/null || true
  [ -f requirements.txt ] && pip install -q -r requirements.txt
  python -m pytest
  ran=1
fi

if [ "$ran" -eq 0 ]; then
  echo "FAIL: no test suite found. Every .feature scenario needs a passing test." >&2
  exit 1
fi
