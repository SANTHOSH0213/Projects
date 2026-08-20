#!/bin/bash

# ==========================================
# Linux Server Health Monitoring Script
# ==========================================

REPORT_DIR="reports"
DATE=$(date "+%Y-%m-%d_%H-%M-%S")
REPORT_FILE="$REPORT_DIR/health_report_$DATE.txt"

# ------------------------------------------
# Create report directory if it doesn't exist
# ------------------------------------------

if [ ! -d "$REPORT_DIR" ]
then
    mkdir -p "$REPORT_DIR"

    if [ $? -ne 0 ]
    then
        echo "ERROR: Failed to create report directory."
        exit 1
    fi
fi

# ------------------------------------------
# Collect system information
# ------------------------------------------

HOSTNAME=$(hostname)
CURRENT_USER=$(whoami)
CURRENT_DATE=$(date)
UPTIME=$(uptime -p)

OS=$(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f2)
KERNEL=$(uname -r)

# ------------------------------------------
# Memory information
# ------------------------------------------

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

# ------------------------------------------
# Disk information
# ------------------------------------------

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

# ------------------------------------------
# Create report
# ------------------------------------------

{
echo "=============================================="
echo "        LINUX SERVER HEALTH REPORT"
echo "=============================================="
echo

echo "Hostname       : $HOSTNAME"
echo "Current User   : $CURRENT_USER"
echo "Date           : $CURRENT_DATE"
echo "Operating Sys  : $OS"
echo "Kernel         : $KERNEL"
echo "Uptime         : $UPTIME"

echo
echo "----------------------------------------------"
echo "MEMORY"
echo "----------------------------------------------"

echo "Memory Usage   : $MEMORY_USAGE%"

if [ "$MEMORY_USAGE" -lt 80 ]
then
    echo "Status         : HEALTHY"
else
    echo "Status         : WARNING"
fi

echo
echo "----------------------------------------------"
echo "DISK"
echo "----------------------------------------------"

echo "Root Usage     : $DISK_USAGE%"

if [ "$DISK_USAGE" -lt 80 ]
then
    echo "Status         : HEALTHY"
else
    echo "Status         : WARNING"
fi

echo
echo "----------------------------------------------"
echo "SERVICES"
echo "----------------------------------------------"

# ------------------------------------------
# SSH Service Check
# ------------------------------------------

if systemctl is-active --quiet ssh
then
    echo "SSH            : RUNNING"
else
    echo "SSH            : NOT RUNNING"
fi

# ------------------------------------------
# Nginx Service Check
# ------------------------------------------

if systemctl is-active --quiet nginx
then
    echo "Nginx          : RUNNING"
else
    echo "Nginx          : NOT RUNNING"
fi

echo
echo "----------------------------------------------"
echo "PROCESS INFORMATION"
echo "----------------------------------------------"

PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes : $PROCESS_COUNT"

echo
echo "----------------------------------------------"
echo "FINAL STATUS"
echo "----------------------------------------------"

if [ "$MEMORY_USAGE" -lt 80 ] && [ "$DISK_USAGE" -lt 80 ]
then
    echo "Server Status  : HEALTHY"
else
    echo "Server Status  : WARNING"
fi

echo
echo "Report saved to:"
echo "$REPORT_FILE"

} | tee "$REPORT_FILE"

echo
echo "Health check completed successfully."
