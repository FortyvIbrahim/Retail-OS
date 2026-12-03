#!/bin/bash
# Double-click to open the Posware prototype in your browser (needs only the Python that comes with macOS).
cd "$(dirname "$0")/site" || exit 1
PORT=8080
( sleep 1; open "http://localhost:$PORT/" ) &
echo "Posware prototype: http://localhost:$PORT/   (close this window to stop)"
python3 -m http.server "$PORT"
