#!/bin/bash

# Linux System Monitor
# Author: Mateja Aleksov

set -u

# Create timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Report location
REPORT_FILE="reports/system-report-$TIMESTAMP.txt"

# Collect system information
HOSTNAME=$(hostname)
CURRENT_DATE=$(date)
UPTIME_INFO=$(uptime -p)

# Disk information
DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')
DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')
DISK_PERCENT=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# RAM information
RAM_TOTAL=$(free -h | awk '/Mem:/ {print $2}')
RAM_USED=$(free -h | awk '/Mem:/ {print $3}')
RAM_FREE=$(free -h | awk '/Mem:/ {print $4}')

RAM_PERCENT=$(free | awk '/Mem:/ {printf "%.1f", ($3/$2)*100}')

# Generate report
{
    echo "=================================================="
    echo "              LINUX SYSTEM MONITOR"
    echo "=================================================="

    echo ""
    echo "DATE: $CURRENT_DATE"
    echo "HOSTNAME: $HOSTNAME"
    echo "UPTIME: $UPTIME_INFO"

    echo ""
    echo "---------------- DISK INFORMATION ----------------"

    echo "Total disk space: $DISK_TOTAL"
    echo "Used disk space: $DISK_USED"
    echo "Free disk space: $DISK_FREE"
    echo "Disk usage: $DISK_PERCENT%"

    if [ "$DISK_PERCENT" -gt 80 ]; then
        echo "WARNING: Disk usage is above 80%!"
    else
        echo "Disk status: OK"
    fi

    echo ""
    echo "---------------- MEMORY INFORMATION --------------"

    echo "Total RAM: $RAM_TOTAL"
    echo "Used RAM: $RAM_USED"
    echo "Free RAM: $RAM_FREE"
    echo "RAM usage: $RAM_PERCENT%"

    echo ""
    echo "---------------- TOP 5 CPU PROCESSES ------------"

    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

    echo ""
    echo "=================================================="
    echo "              MONITORING COMPLETE"
    echo "=================================================="

} | tee "$REPORT_FILE"

echo ""
echo "Report saved successfully:"
echo "$REPORT_FILE"
