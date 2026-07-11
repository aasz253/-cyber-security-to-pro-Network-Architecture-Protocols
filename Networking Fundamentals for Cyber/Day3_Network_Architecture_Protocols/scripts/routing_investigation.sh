#!/bin/bash
# ============================================================================
# ROUTING INVESTIGATION TOOL
# ============================================================================
# Purpose: Trace network paths and analyze routing information
# Usage: ./routing_investigation.sh <target>
# ============================================================================

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                 ROUTING INVESTIGATION TOOL                   ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Usage: $0 <target>"
    echo "Example: $0 google.com"
    echo "Example: $0 8.8.8.8"
    exit 1
fi

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                 ROUTING INVESTIGATION TOOL                   ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "Target: $TARGET"
echo "Investigation Started: $(date)"
echo ""

# 1. Show routing table
echo "═══════════════════════════════════════════════════════════════"
echo "[1] ROUTING TABLE"
echo "═══════════════════════════════════════════════════════════════"
ip route show
echo ""

# 2. Default Gateway
echo "═══════════════════════════════════════════════════════════════"
echo "[2] DEFAULT GATEWAY"
echo "═══════════════════════════════════════════════════════════════"
DEFAULT_GW=$(ip route | grep default | awk '{print $3}')
if [ -n "$DEFAULT_GW" ]; then
    echo "Default Gateway: $DEFAULT_GW"
else
    echo "No default gateway found"
fi
echo ""

# 3. Traceroute
echo "═══════════════════════════════════════════════════════════════"
echo "[3] TRACEROUTE TO $TARGET"
echo "═══════════════════════════════════════════════════════════════"
if command -v traceroute &> /dev/null; then
    traceroute -n $TARGET 2>/dev/null | head -15
else
    echo "traceroute not installed. Install with: sudo apt install traceroute"
fi
echo ""

# 4. Ping with TTL Detection
echo "═══════════════════════════════════════════════════════════════"
echo "[4] TTL DETECTION"
echo "═══════════════════════════════════════════════════════════════"
TTL_INFO=$(ping -c 1 $TARGET 2>/dev/null | grep ttl)
if [ -n "$TTL_INFO" ]; then
    echo "$TTL_INFO"
    TTL=$(echo "$TTL_INFO" | grep -oP 'ttl=\K[0-9]+')
    if [ -n "$TTL" ]; then
        if [ "$TTL" -le 64 ]; then
            echo " -> Likely Linux/Unix/macOS (TTL <= 64)"
        elif [ "$TTL" -le 128 ]; then
            echo " -> Likely Windows (TTL <= 128)"
        elif [ "$TTL" -le 255 ]; then
            echo " -> Likely Network Device/Cisco (TTL <= 255)"
        fi
    fi
else
    echo "Unable to detect TTL (target may be blocking ICMP)"
fi
echo ""

# 5. MTR (Combined ping + traceroute)
echo "═══════════════════════════════════════════════════════════════"
echo "[5] MTR ANALYSIS (Combined ping + traceroute)"
echo "═══════════════════════════════════════════════════════════════"
if command -v mtr &> /dev/null; then
    echo "Running MTR with 5 packets..."
    mtr -n -c 5 $TARGET 2>/dev/null
else
    echo "mtr not installed. Install with: sudo apt install mtr-tiny"
fi
echo ""

# 6. Network Statistics
echo "═══════════════════════════════════════════════════════════════"
echo "[6] NETWORK STATISTICS"
echo "═══════════════════════════════════════════════════════════════"
echo "Active Connections:"
ss -tuln 2>/dev/null | head -10
echo ""

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                  INVESTIGATION COMPLETE                      ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
