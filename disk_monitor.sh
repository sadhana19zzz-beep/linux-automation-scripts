#!/bin/bash

echo "Disk Monitoring Script"
echo "----------------------"

echo "NOTE: Accurate disk percentage monitoring requires Linux/WSL environment."
echo "On Git Bash (Windows), 'df' output is not reliable for automation."

echo ""
echo "System fallback info:"
df -h