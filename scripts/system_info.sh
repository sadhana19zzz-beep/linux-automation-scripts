#!/bin/bash

echo "===== SYSTEM INFORMATION ====="

echo "Hostname:"
hostname

echo ""

echo "Current User:"
whoami

echo ""

echo "Date and Time:"
date

echo ""


echo "Memory Usage (Windows):"
echo "Memory Usage (simple):"
cat /proc/meminfo | head -n 5

echo ""

echo "Disk Usage:"
df -h