#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ -x ../.venv/bin/python ]; then
    interpreter=../.venv/bin/python
else
    [ -x .venv/bin/python ] || uv venv .venv
    interpreter=.venv/bin/python
fi
export UV_CACHE_DIR="$PWD/.uv-cache"
exec uv run --offline --no-project --env-file .env "$interpreter" -B server.py
