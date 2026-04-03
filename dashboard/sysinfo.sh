#!/bin/bash

hostname=$(hostname)
uptime=$(uptime -p)
cpu=$(uptime | awk -F'load average:' '{ print $2 }')
memory=$(free -h | awk '/Mem:/ {print $3 "/" $2}')
disk=$(df -h / | awk 'NR==2 {print $3 "/" $2}')

cat <<EOF
{
  "hostname": "$hostname",
  "uptime": "$uptime",
  "cpu_load": "$cpu",
  "memory": "$memory",
  "disk": "$disk"
}
EOF
