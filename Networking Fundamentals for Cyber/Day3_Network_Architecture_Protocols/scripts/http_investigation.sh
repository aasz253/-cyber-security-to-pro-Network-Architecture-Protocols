#!/bin/bash
# ============================================================================
# HTTP/HTTPS INVESTIGATION TOOL
# ============================================================================
# Purpose: Analyze web security headers and SSL/TLS configuration
# Usage: ./http_investigation.sh <url>
# ============================================================================

URL=$1

if [ -z "$URL" ]; then
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║               HTTP/HTTPS INVESTIGATION TOOL                  ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "Usage: $0 <url>"
    echo "Example: $0 https://google.com"
    echo "Example: $0 https://example.com"
    exit 1
fi

# Extract domain from URL
DOMAIN=$(echo $URL | sed -E 's|https?://([^/]+).*|\1|')

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║               HTTP/HTTPS INVESTIGATION TOOL                  ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "URL: $URL"
echo "Domain: $DOMAIN"
echo "Investigation Started: $(date)"
echo ""

# 1. HTTP Headers
echo "═══════════════════════════════════════════════════════════════"
echo "[1] HTTP RESPONSE HEADERS"
echo "═══════════════════════════════════════════════════════════════"
curl -I -s --max-time 10 $URL 2>/dev/null
echo ""

# 2. Security Headers Check
echo "═══════════════════════════════════════════════════════════════"
echo "[2] SECURITY HEADERS ANALYSIS"
echo "═══════════════════════════════════════════════════════════════"

HEADERS=$(curl -I -s --max-time 10 $URL 2>/dev/null)

# Check for important security headers
check_header() {
    HEADER=$1
    VALUE=$(echo "$HEADERS" | grep -i "$HEADER" | head -1)
    if [ -n "$VALUE" ]; then
        echo "✅ $VALUE"
    else
        echo "❌ Missing: $HEADER"
    fi
}

check_header "Strict-Transport-Security"
check_header "Content-Security-Policy"
check_header "X-Frame-Options"
check_header "X-Content-Type-Options"
check_header "X-XSS-Protection"
check_header "Referrer-Policy"
check_header "Permissions-Policy"
echo ""

# 3. SSL/TLS Certificate Check
echo "═══════════════════════════════════════════════════════════════"
echo "[3] SSL/TLS CERTIFICATE INFORMATION"
echo "═══════════════════════════════════════════════════════════════"
if echo "$URL" | grep -q "https"; then
    echo | openssl s_client -connect $DOMAIN:443 -servername $DOMAIN 2>/dev/null | openssl x509 -noout -subject -issuer -dates 2>/dev/null
else
    echo "⚠️  URL is not HTTPS - No SSL certificate to check"
fi
echo ""

# 4. SSL Certificate Chain
echo "═══════════════════════════════════════════════════════════════"
echo "[4] SSL CERTIFICATE CHAIN"
echo "═══════════════════════════════════════════════════════════════"
if echo "$URL" | grep -q "https"; then
    openssl s_client -connect $DOMAIN:443 -showcerts -servername $DOMAIN 2>/dev/null | grep -E "subject=|issuer=" | head -10
else
    echo "⚠️  URL is not HTTPS - No certificate chain to check"
fi
echo ""

# 5. Server Information
echo "═══════════════════════════════════════════════════════════════"
echo "[5] SERVER INFORMATION"
echo "═══════════════════════════════════════════════════════════════"
SERVER=$(echo "$HEADERS" | grep -i "Server:" | head -1)
POWERED_BY=$(echo "$HEADERS" | grep -i "X-Powered-By:" | head -1)

if [ -n "$SERVER" ]; then
    echo "Server: $SERVER"
else
    echo "Server: Not disclosed"
fi

if [ -n "$POWERED_BY" ]; then
    echo "Powered By: $POWERED_BY"
else
    echo "Powered By: Not disclosed"
fi
echo ""

# 6. HTTP to HTTPS Redirect Check
echo "═══════════════════════════════════════════════════════════════"
echo "[6] HTTP TO HTTPS REDIRECT CHECK"
echo "═══════════════════════════════════════════════════════════════"
if echo "$URL" | grep -q "https"; then
    HTTP_URL=$(echo $URL | sed 's/https:/http:/')
    REDIRECT=$(curl -I -s --max-time 5 -o /dev/null -w "%{http_code}" $HTTP_URL 2>/dev/null)
    if [ "$REDIRECT" = "301" ] || [ "$REDIRECT" = "302" ]; then
        echo "✅ HTTP redirects to HTTPS (Status: $REDIRECT)"
    else
        echo "❌ No HTTP to HTTPS redirect (Status: $REDIRECT)"
    fi
else
    echo "⚠️  URL is already HTTP"
fi
echo ""

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║                  INVESTIGATION COMPLETE                      ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
