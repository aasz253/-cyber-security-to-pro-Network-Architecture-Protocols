#!/bin/bash
# ============================================================================
# DNS INVESTIGATION TOOL
# ============================================================================
# Purpose: Enumerate DNS records and gather domain information
# Usage: ./dns_investigation.sh <domain>
# ============================================================================

DOMAIN=$1

if [ -z "$DOMAIN" ]; then
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                   DNS INVESTIGATION TOOL                     ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Usage: $0 <domain>"
    echo "Example: $0 google.com"
    echo "Example: $0 example.com"
    exit 1
fi

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                   DNS INVESTIGATION TOOL                     ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "Domain: $DOMAIN"
echo "Investigation Started: $(date)"
echo ""

# 1. A Record (IPv4)
echo "═══════════════════════════════════════════════════════════════"
echo "[1] A RECORDS (IPv4)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN A
echo ""

# 2. AAAA Record (IPv6)
echo "═══════════════════════════════════════════════════════════════"
echo "[2] AAAA RECORDS (IPv6)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN AAAA
echo ""

# 3. MX Records (Mail)
echo "═══════════════════════════════════════════════════════════════"
echo "[3] MX RECORDS (MAIL SERVERS)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN MX | sort -n
echo ""

# 4. NS Records (Name Servers)
echo "═══════════════════════════════════════════════════════════════"
echo "[4] NS RECORDS (NAME SERVERS)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN NS
echo ""

# 5. CNAME Records (Aliases)
echo "═══════════════════════════════════════════════════════════════"
echo "[5] CNAME RECORDS (ALIASES)"
echo "═══════════════════════════════════════════════════════════════"
CNAME=$(dig +short $DOMAIN CNAME)
if [ -n "$CNAME" ]; then
    echo "$CNAME"
else
    echo "No CNAME records found"
fi
echo ""

# 6. TXT Records (SPF, DKIM, etc.)
echo "═══════════════════════════════════════════════════════════════"
echo "[6] TXT RECORDS (SPF, DKIM, etc.)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN TXT
echo ""

# 7. SOA Record (Start of Authority)
echo "═══════════════════════════════════════════════════════════════"
echo "[7] SOA RECORD (START OF AUTHORITY)"
echo "═══════════════════════════════════════════════════════════════"
dig +short $DOMAIN SOA
echo ""

# 8. WHOIS Information
echo "═══════════════════════════════════════════════════════════════"
echo "[8] WHOIS INFORMATION"
echo "═══════════════════════════════════════════════════════════════"
if command -v whois &> /dev/null; then
    whois $DOMAIN 2>/dev/null | grep -E "Domain Name|Registrar|Creation Date|Expiration Date|Updated Date" | head -10
else
    echo "whois not installed. Install with: sudo apt install whois"
fi
echo ""

# 9. DNS Trace (Partial)
echo "═══════════════════════════════════════════════════════════════"
echo "[9] DNS RESOLUTION TRACE"
echo "═══════════════════════════════════════════════════════════════"
dig +trace $DOMAIN 2>/dev/null | head -20
echo ""

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                  INVESTIGATION COMPLETE                      ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
