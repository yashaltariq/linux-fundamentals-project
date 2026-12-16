#!/bin/bash

SOURCE="$HOME/linux-fundamentals-project/site"
DEST="$HOME/backups"
DATE=$(date '+%Y%m%d_%H%M%S')

mkdir -p "$DEST"

tar -czf "$DEST/website_backup_$DATE.tar.gz" -C "$HOME/linux-fundamentals-project" site || exit 1

ls -1t "$DEST"/website_backup_*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm --

echo "Backup completed: website_backup_$DATE.tar.gz"
