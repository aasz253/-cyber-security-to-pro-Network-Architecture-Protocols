#!/bin/bash
# Fast subnet ping sweep
# Usage: ./ping_sweep.sh

echo "[*] Scanning /22 subnet..."
for i in {180..183}; do
  for j in {0..255}; do
    ping -c 1 -W 1 192.168.$i.$j 2>/dev/null | grep "64 bytes" | cut -d" " -f4 | cut -d":" -f1 &
  done
done | sort -u > live_hosts.txt

echo "[*] Found $(wc -l < live_hosts.txt) live hosts"
echo "[*] Results saved to live_hosts.txt"