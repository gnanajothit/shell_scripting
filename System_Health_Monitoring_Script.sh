#!/bin/bash


CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
MEMORY=$(free | grep Mem | awk '{print int($3/$2 * 100)}')
DISK=$(df / | tail -1 | awk '{print int($5)}')
PROCESS="bash"

echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEMORY%"
echo "Disk Usage: $DISK%"

if [ $CPU -gt 80 ]; then
  echo "Alert: CPU usage is above 80%"
fi

if [ $MEMORY -gt 80 ]; then
  echo "Alert: Memory usage is above 80%"
fi

if [ $DISK -gt 90 ]; then
  echo "Alert: Disk usage is above 90%"
fi

if ! pgrep -x "$PROCESS" > /dev/null; then
  echo "Alert: Process $PROCESS is not running!"
else
  echo "Process $PROCESS is running"
fi
