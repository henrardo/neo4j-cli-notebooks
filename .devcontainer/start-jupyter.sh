#!/usr/bin/env bash
# PLATFORM FILE — DO NOT MODIFY without coordinating with the GraphAcademy team.
#
# Idempotently starts a long-running Jupyter server on port 8888 with config the
# GraphAcademy kernel bridge expects:
#   - No token / no password — port visibility is the auth boundary.
#   - SHELL=/bin/bash — so the embedded terminal runs bash, not /bin/sh.
#   - Permissive CORS — bridge connects from a different origin in production.
#
# Wired up via three devcontainer lifecycle hooks (postCreate, postStart,
# postAttach) for reliability. The script's port-based readiness check makes
# repeat invocations no-ops.
set -euo pipefail

LOG=/tmp/jupyter.log

# Already running? Skip.
if curl -s --max-time 2 http://localhost:8888/api/status > /dev/null 2>&1; then
    echo "[jupyter] already running on port 8888"
    exit 0
fi

# Install Jupyter if it's somehow missing (requirements.txt usually covers this).
if ! command -v jupyter > /dev/null 2>&1; then
    echo "[jupyter] jupyter binary not found, installing..."
    pip install --quiet jupyter jupyter-server
fi

echo "[jupyter] $(date) starting jupyter server" >> "$LOG"
SHELL=/bin/bash nohup jupyter server \
    --ip=0.0.0.0 \
    --port=8888 \
    --no-browser \
    --ServerApp.token='' \
    --ServerApp.password='' \
    --ServerApp.disable_check_xsrf=True \
    --ServerApp.allow_origin='*' \
    --ServerApp.allow_remote_access=True \
    --ServerApp.root_dir="${PWD}" \
    >> "$LOG" 2>&1 &

# Quick readiness probe so the lifecycle hook returns a useful status.
for i in 1 2 3 4 5 6 7 8; do
    if curl -s --max-time 2 http://localhost:8888/api/status > /dev/null 2>&1; then
        echo "[jupyter] started on port 8888 (logs: $LOG)"
        exit 0
    fi
    sleep 1
done

echo "[jupyter] failed to come up in 8 seconds; check $LOG"
tail -n 30 "$LOG" 2>/dev/null
exit 1
