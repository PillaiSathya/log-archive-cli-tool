#!/bin/bash

# Log Archive Tool
# Author: Sathya
# Description: Compress logs and store archives with timestamp

# check argument
if [ -z "$1" ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

LOG_DIR="$1"
ARCHIVE_DIR="../archives"
LOG_FILE="../archive_log.txt"

# check if directory exists
if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

# create archive directory
mkdir -p "$ARCHIVE_DIR"

# timestamp
DATE=$(date +"%Y%m%d_%H%M%S")

ARCHIVE_NAME="logs_archive_$DATE.tar.gz"
ARCHIVE_PATH="$ARCHIVE_DIR/$ARCHIVE_NAME"

# compress logs
tar -czf "$ARCHIVE_PATH" "$LOG_DIR"

# check if compression succeeded
if [ $? -eq 0 ]; then
    echo "[$(date)] SUCCESS: Archived $LOG_DIR → $ARCHIVE_PATH" >> "$LOG_FILE"
    echo "Logs archived successfully."
else
    echo "[$(date)] ERROR: Failed to archive $LOG_DIR" >> "$LOG_FILE"
    echo "Archive failed."
fi

# remove archives older than 7 days
find "$ARCHIVE_DIR" -type f -name "*.tar.gz" -mtime +7 -delete
