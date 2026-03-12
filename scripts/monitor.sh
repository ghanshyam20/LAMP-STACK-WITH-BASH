#!/bin/bash

LOG="logs/monitor.log"

echo "System Monitoring Report" >> $LOG
date >> $LOG

echo "CPU Load:" >> $LOG
uptime >> $LOG

echo "Memory Usage:" >> $LOG
free -h >> $LOG

echo "Disk Usage:" >> $LOG
df -h >> $LOG

echo "--------------------------------" >> $LOG
