#!/bin/bash

echo "📄 Log Analysis Report"
echo "----------------------"

LOG_FILE="/var/log/syslog"

# Git Bash fallback (because syslog won't exist on Windows)
if [ ! -f "$LOG_FILE" ]; then
    echo "⚠ syslog not found (Windows/Git Bash detected)"
    echo "Using sample logs instead..."

    echo -e "ERROR: Disk failure\nWARNING: High CPU\nINFO: System boot\nERROR: Network issue" > sample.log
    LOG_FILE="sample.log"
fi

echo ""
echo "🔴 Errors found:"
grep -i "error" $LOG_FILE

echo ""
echo "🟡 Warnings found:"
grep -i "warning" $LOG_FILE

echo ""
echo "🟢 Info logs:"
grep -i "info" $LOG_FILE