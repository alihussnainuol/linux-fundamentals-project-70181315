#!/bin/bash
# backup.sh - timestamped tar.gz of site/ in ~/backups, keeps the last 3
DIR="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$DIR/site"; DEST="$HOME/backups"
[ -d "$SRC" ] || { echo "ERROR: $SRC not found" >&2; exit 1; }
mkdir -p "$DEST"
tar -czf "$DEST/site-$(date +%F_%H%M%S).tar.gz" -C "$DIR" site || { echo "ERROR: backup failed" >&2; exit 2; }
ls -1t "$DEST"/site-*.tar.gz | tail -n +4 | xargs -r rm --
echo "Backup OK"
