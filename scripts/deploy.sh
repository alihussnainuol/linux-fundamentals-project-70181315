#!/bin/bash
# deploy.sh - builds the image, replaces the container, runs the health check
IMAGE="mysite"; TAG="${1:-1.0}"; NAME="portfolio"
DIR="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$DIR/Dockerfile" ] || { echo "ERROR: Dockerfile not found in $DIR" >&2; exit 1; }
docker build -t "$IMAGE:$TAG" "$DIR" || { echo "ERROR: build failed" >&2; exit 2; }
docker stop "$NAME" >/dev/null 2>&1
docker rm "$NAME" >/dev/null 2>&1
docker run -d --name "$NAME" --restart unless-stopped -p 80:80 "$IMAGE:$TAG" || { echo "ERROR: could not start container" >&2; exit 3; }
sleep 2
"$DIR/scripts/healthcheck.sh" || { echo "ERROR: health check failed after deploy" >&2; exit 4; }
echo "Deploy OK"
