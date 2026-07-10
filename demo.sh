#!/bin/bash
# Quick demo of your cyber skills

echo "🔥 Linux Cyber Security Demo 🔥"
echo "==============================="
echo ""
echo "1. Network Information:"
ip route | grep default
echo ""
echo "2. Open Ports (SSH, HTTP, HTTPS):"
ss -tulpn | grep -E "22|80|443"
echo ""
echo "3. ARP Table (first 5):"
arp -a | head -5
echo ""
echo "4. Ping Test (Google):"
ping -c 2 8.8.8.8 | grep "bytes from"
echo ""
echo "✅ All systems nominal!"