#!/bin/bash

echo "🔍 Process Monitoring Report"
echo "----------------------------"

echo ""
echo "Top 5 CPU consuming processes:"
ps aux | sort -k 3 -nr | head -6

echo ""
echo "Top 5 Memory consuming processes:"
ps aux | sort -k 4 -nr | head -6