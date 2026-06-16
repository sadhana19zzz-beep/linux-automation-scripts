#!/bin/bash

# Backup script for Linux Automation Project

SOURCE_DIR=$1
BACKUP_DIR="$HOME/linux_backups"

# Create backup folder if not exists
mkdir -p "$BACKUP_DIR"

# Timestamp
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Backup file name
BACKUP_FILE="backup_$DATE.tar.gz"

# Create backup
tar -czf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR"

echo "✅ Backup completed successfully!"
echo "File saved at: $BACKUP_DIR/$BACKUP_FILE"