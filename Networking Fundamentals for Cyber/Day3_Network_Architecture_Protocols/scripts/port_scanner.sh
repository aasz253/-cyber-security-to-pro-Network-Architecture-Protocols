#!/bin/bash
# ============================================================================
# PORT SCANNER TOOL
# ============================================================================
# Purpose: Scan common ports on a target system
# Usage: ./port_scanner.sh <target_ip>
# ============================================================================

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                    PORT SCANNER TOOL                         ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Usage: $0 <target_ip>"
    echo "Example: $0 192.168.1.1"
    echo "Example: $0 google.com"
    exit 1
fi

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                    PORT SCANNER TOOL                         ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "Target: $TARGET"
echo "Scan Started: $(date)"
echo ""

# Define ports with descriptions
declare -A PORT_INFO
PORT_INFO[21]="FTP - File Transfer Protocol"
PORT_INFO[22]="SSH - Secure Shell"
PORT_INFO[23]="Telnet - Remote Access (Insecure)"
PORT_INFO[25]="SMTP - Email Sending"
PORT_INFO[53]="DNS - Domain Name System"
PORT_INFO[80]="HTTP - Web Traffic"
PORT_INFO[110]="POP3 - Email Retrieval"
PORT_INFO[143]="IMAP - Email Retrieval"
PORT_INFO[443]="HTTPS - Secure Web Traffic"
PORT_INFO[445]="SMB - File Sharing (Windows)"
PORT_INFO[993]="IMAPS - Secure IMAP"
PORT_INFO[995]="POP3S - Secure POP3"
PORT_INFO[1433]="MSSQL - Microsoft SQL Server"
PORT_INFO[3306]="MySQL - Database"
PORT_INFO[3389]="RDP - Remote Desktop (Windows)"
PORT_INFO[5432]="PostgreSQL - Database"
PORT_INFO[5900]="VNC - Virtual Network Computing"
PORT_INFO[8080]="HTTP-ALT - Alternative HTTP"

# Common ports to scan
COMMON_PORTS="21 22 23 25 53 80 110 143 443 445 993 995 1433 3306 3389 5432 5900 8080"

echo "═══════════════════════════════════════════════════════════════"
echo "SCANNING COMMON PORTS..."
echo "═══════════════════════════════════════════════════════════════"
echo ""

OPEN_PORTS=0
CLOSED_PORTS=0

for port in $COMMON_PORTS; do
    timeout 1 bash -c "echo >/dev/tcp/$TARGET/$port" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✅ Port $port is OPEN    - ${PORT_INFO[$port]}"
        OPEN_PORTS=$((OPEN_PORTS + 1))
    else
        echo "❌ Port $port is CLOSED  - ${PORT_INFO[$port]}"
        CLOSED_PORTS=$((CLOSED_PORTS + 1))
    fi
done

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "SCAN SUMMARY"
echo "═══════════════════════════════════════════════════════════════"
echo "Target: $TARGET"
echo "Open Ports: $OPEN_PORTS"
echo "Closed Ports: $CLOSED_PORTS"
echo "Scan Completed: $(date)"
echo ""

if [ $OPEN_PORTS -gt 0 ]; then
    echo "⚠️  WARNING: Open ports detected!"
    echo "   Consider reviewing firewall rules and closing unnecessary services."
fi

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                    SCAN COMPLETE                             ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
