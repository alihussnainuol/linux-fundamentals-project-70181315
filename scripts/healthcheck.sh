#!/bin/bash
# healthcheck.sh - checks that /health.txt returns HTTP 200 and logs the result
URL="${1:-http://localhost/health.txt}"
LOG="$HOME/healthcheck.log"
command -v curl >/dev/null 2>&1 || { echo "ERROR: curl not installed" >&2; exit 2; }
CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL")
if [ "$CODE" = "200" ]; then
  echo "$(date '+%F %T') OK (HTTP $CODE)" >> "$LOG"; exit 0
else
  echo "$(date '+%F %T') FAIL (HTTP $CODE)" >> "$LOG"
  echo "ERROR: health check failed, got HTTP $CODE from $URL" >&2; exit 1
fi
