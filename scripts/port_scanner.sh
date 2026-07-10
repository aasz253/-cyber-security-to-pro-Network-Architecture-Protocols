#!/bin/bash
# Simple port scanner for live hosts
# Usage: ./port_scanner.sh live_hosts.txt

if [ -z "$1" ]; then
  echo "Usage: $0 <hosts_file>"
  exit 1
fi

echo "[*] Scanning hosts from $1..."
while read ip; do
  echo "------ $ip ------"
  for port in 80 443 22 21 23 445 3389; do
    nc -zv $ip $port 2>&1 | grep -v "refused" | grep -v "timed out" &
  done
done < $1