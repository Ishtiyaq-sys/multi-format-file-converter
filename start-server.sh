#!/bin/bash
# Start the server in the background; stop it with ./stop-server.sh

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR" || exit 1

if [ ! -d venv ]; then
    echo "No venv found. Run ./run.sh once first, or create one with: python3 -m venv venv && pip install -r requirements.txt"
    exit 1
fi

# shellcheck disable=SC1091
source venv/bin/activate

echo "Starting the file converter on http://127.0.0.1:8000 ..."
uvicorn main:app --host 127.0.0.1 --port 8000 > /tmp/compression-server.log 2>&1 &

SERVER_PID=$!
echo "$SERVER_PID" > /tmp/compression-server.pid

sleep 3
if command -v xdg-open >/dev/null 2>&1; then
    xdg-open http://127.0.0.1:8000 >/dev/null 2>&1 || true
elif command -v open >/dev/null 2>&1; then
    open http://127.0.0.1:8000
fi

wait "$SERVER_PID"
