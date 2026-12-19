#!/usr/bin/env bash
# Start the self-contained wasmdroid (Android 17 / LineageOS 24) page.
# Usage: ./start.sh            -> http://127.0.0.1:8497/
#        PORT=9000 ./start.sh  -> another port
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v node >/dev/null 2>&1; then
	echo "start.sh: node is required (Node 22+ for TypeScript type stripping)" >&2
	exit 1
fi
PORT="${PORT:-8497}"
echo "wasmdroid: http://127.0.0.1:$PORT/  (Ctrl+C to stop)"
exec env PORT="$PORT" node serve.mjs
