#!/bin/bash
# ============================================================================
# IP ADDRESS INVESTIGATION TOOL
# ============================================================================
# Purpose: Discover your network configuration and IP information
# Usage: ./ip_investigation.sh
# ============================================================================

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║              IP ADDRESS INVESTIGATION TOOL                   ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""

# 1. Find your private IP
echo "═══════════════════════════════════════════════════════════════"
echo "[1] YOUR PRIVATE IP ADDRESS"
echo "═══════════════════════════════════════════════════════════════"
ip a | grep "inet " | grep -v 127.0.0.1 | awk '{print "    Interface:", $NF, "-> IP:", $2}'
echo ""

# 2. Find your public IP (external)
echo "═══════════════════════════════════════════════════════════════"
echo "[2] YOUR PUBLIC IP ADDRESS"
echo "═══════════════════════════════════════════════════════════════"
PUBLIC_IP=$(curl -s --max-time 5 ifconfig.me 2>/dev/null)
if [ -n "$PUBLIC_IP" ]; then
    echo "    Public IP: $PUBLIC_IP"
else
    echo "    Unable to fetch public IP (check internet connection)"
fi
echo ""

# 3. Find your default gateway
echo "═══════════════════════════════════════════════════════════════"
echo "[3] DEFAULT GATEWAY"
echo "═══════════════════════════════════════════════════════════════"
ip route | grep default | awk '{print "    Gateway:", $3, "via", $5}'
echo ""

# 4. Find your subnet mask/CIDR
echo "═══════════════════════════════════════════════════════════════"
echo "[4] SUBNET INFORMATION"
echo "═══════════════════════════════════════════════════════════════"
ip a | grep "inet " | grep -v 127.0.0.1 | while read line; do
    CIDR=$(echo $line | awk '{print $2}' | cut -d'/' -f2)
    echo "    CIDR: /$CIDR"
    # Calculate subnet mask
    MASK=""
    for i in {1..4}; do
        if [ $CIDR -ge 8 ]; then
            MASK="${MASK}255."
            CIDR=$((CIDR-8))
        elif [ $CIDR -gt 0 ]; then
            BITS=$((2**CIDR - 1))
            OCTET=$((256 - BITS - 1))
            MASK="${MASK}${OCTET}."
            CIDR=0
        else
            MASK="${MASK}0."
        fi
    done
    echo "    Subnet Mask: $(echo $MASK | sed 's/\.$//')"
done
echo ""

# 5. Find your DNS servers
echo "═══════════════════════════════════════════════════════════════"
echo "[5] DNS SERVERS"
echo "═══════════════════════════════════════════════════════════════"
if [ -f /etc/resolv.conf ]; then
    grep nameserver /etc/resolv.conf | awk '{print "    DNS Server:", $2}'
else
    echo "    /etc/resolv.conf not found"
fi
echo ""

# 6. Network Interface Summary
echo "═══════════════════════════════════════════════════════════════"
echo "[6] NETWORK INTERFACES"
echo "═══════════════════════════════════════════════════════════════"
ip -br a | awk '{printf "    %-10s %-20s %s\n", $1, $3, $2}'
echo ""

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                    INVESTIGATION COMPLETE                    ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
