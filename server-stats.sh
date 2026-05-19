#!/bin/bash

echo "===== Server Stats ====="
echo

# OS Version
echo "OS Version:"
cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"'
echo

# Uptime
echo "Uptime:"
uptime -p
echo

# Load Average
echo "Load Average:"
uptime | awk -F'load average:' '{print $2}'
echo

# CPU Usage
echo "CPU Usage:"
top -bn1 | grep "Cpu" | awk '{printf "CPU Usage: %.2f%%\n", 100 - $8}'
echo

# Memory Usage
echo "Memory Usage:"
free -m | awk '/Mem/ {
  printf "Used: %dMB / Total: %dMB (%.2f%%)\n", $3, $2, $3/$2 * 100
  printf "Free: %dMB (%.2f%%)\n", $4, $4/$2 * 100
}'
echo

# Disk Usage
echo "Disk Usage:"
df -h --total | awk '/total/ {
  print "Used: " $3 " / Total: " $2 " (" $5 " used)"
  print "Free: " $4
}'
echo

# Top 5 CPU Processes
echo "Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo

# Top 5 Memory Processes
echo "Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo

# Logged in users
echo "Logged in Users:"
who
echo