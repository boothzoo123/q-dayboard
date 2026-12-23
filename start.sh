#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
PORT="${Q_DAYBOARD_PORT:-8790}"
echo "Starting Q Dayboard at http://127.0.0.1:${PORT}/ ..."
if command -v open >/dev/null 2>&1; then
  (sleep 1 && open "http://127.0.0.1:${PORT}/") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "http://127.0.0.1:${PORT}/") &
fi
exec python3 server.py
