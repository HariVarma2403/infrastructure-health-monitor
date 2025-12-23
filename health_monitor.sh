#!/bin/bash

LOG="$HOME/infrastructure-health-monitor/health_monitor.log"
TIME=$(TZ="Asia/Kolkata" date)

CPU_LOAD=$(uptime | awk -F'load average:' '{ print $2 }' | cut -d',' -f1)
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

STATUS="OK"
if [ "$DISK_USAGE" -gt 80 ]; then
  STATUS="WARNING - Disk usage high"
fi

{
echo "==================================="
echo "Health Check at $TIME"
echo "CPU Load: $CPU_LOAD"
echo "Disk Usage: $DISK_USAGE%"
echo "System Status: $STATUS"
echo "==================================="
} >> "$LOG"