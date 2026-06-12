#!/bin/bash

# Project 13 - Service Monitor Script
# This script lists active system services and saves them to a timestamped log file.

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOGFILE="services-log-$TIMESTAMP.txt"

echo "Service Monitor Report" > "$LOGFILE"
echo "Generated on: $(date)" >> "$LOGFILE"
echo "Hostname: $(hostname)" >> "$LOGFILE"
echo "User: $(whoami)" >> "$LOGFILE"
echo "----------------------------------------" >> "$LOGFILE"

systemctl list-units --type=service --state=running >> "$LOGFILE"

echo "----------------------------------------" >> "$LOGFILE"
echo "Report saved to $LOGFILE"
