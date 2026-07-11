# 🌐 HTTP vs HTTPS - The Web's Protocol

<div align="center">

![HTTP](https://img.shields.io/badge/HTTP-UNSECURE-red?style=for-the-badge)
![HTTPS](https://img.shields.io/badge/HTTPS-SECURE-green?style=for-the-badge)
![SSL](https://img.shields.io/badge/SSL--TLS-ENCRYPTION-blue?style=for-the-badge)

</div>

---

## 📖 What is HTTP/HTTPS?

**HTTP** (HyperText Transfer Protocol) is the foundation of web communication. **HTTPS** is HTTP with **SSL/TLS encryption** for security.

> **"HTTP sends data in plain text. HTTPS encrypts it. Always use HTTPS."**

---

## 🔄 HTTP vs HTTPS Comparison

```
┌─────────────────────────────────────────────────────────────────┐
│                    HTTP vs HTTPS                                │
├──────────────────────────────┬──────────────────────────────────┤
│         HTTP (Port 80)       │        HTTPS (Port 443)          │
├──────────────────────────────┼──────────────────────────────────┤
│ ❌ Plain text transmission   │ ✅ Encrypted with SSL/TLS       │
│ ❌ Vulnerable to sniffing    │ ✅ Protected from eavesdropping │
│ ❌ No encryption             │ ✅ End-to-end encryption        │
│ ❌ Vulnerable to MITM        │ ✅ Certificate authentication   │
│ ❌ No data integrity         │ ✅ Data integrity protected     │
│ ❌ No server authentication  │ ✅ Server identity verified     │
├──────────────────────────────┼──────────────────────────────────┤
│ USE CASES:                   │ USE CASES:                       │
│ • Non-sensitive websites     │ • Banking/Financial             │
│ • HTTP APIs (internal)       │ • E-commerce                    │
│ • Development only           │ • Login pages                   │
│                              │ • Any sensitive data            │
└──────────────────────────────┴──────────────────────────────────┘
```

---

## 🔐 SSL/TLS Certificate Chain

```
┌─────────────────────────────────────────────────────────────────┐
│                  SSL/TLS CERTIFICATE CHAIN                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ROOT CA (Certificate Authority)                                │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  • Pre-installed in browser/OS                          │   │
│  │  • Self-signed, trusted by default                      │   │
│  │  • Examples: Let's Encrypt, DigiCert, Comodo            │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  INTERMEDIATE CA                                                │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  • Signed by Root CA                                    │   │
│  │  • Issues end-entity certificates                       │   │
│  │  • Provides additional security layer                   │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  END-ENTITY CERTIFICATE (Server Certificate)                    │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  • Issued to specific domain                            │   │
│  │  • Contains public key                                  │   │
│  │  • Verified by browser against chain                    │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
│  VALIDATION: Browser checks → Intermediate → Root → TRUSTED ✅ │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔄 HTTPS Handshake Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    HTTPS TLS HANDSHAKE                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  CLIENT                                              SERVER     │
│    │                                                   │        │
│    │──── ClientHello ────────────────────────────────>│        │
│    │     (Supported TLS versions, cipher suites)       │        │
│    │                                                   │        │
│    │<─── ServerHello + Certificate ───────────────────│        │
│    │     (Selected TLS version, server cert)           │        │
│    │                                                   │        │
│    │──── Verify Certificate ──────────────────────────>│        │
│    │     (Check against CA certificates)               │        │
│    │                                                   │        │
│    │──── Key Exchange ────────────────────────────────>│        │
│    │     (Generate session key)                        │        │
│    │                                                   │        │
│    │<─── Encrypted Communication ─────────────────────│        │
│    │     (All data now encrypted)                      │        │
│    │                                                   │        │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔍 HTTP Security Headers

| Header | Purpose | Example |
|--------|---------|---------|
| **Strict-Transport-Security** | Force HTTPS | `max-age=31536000` |
| **Content-Security-Policy** | Prevent XSS | `default-src 'self'` |
| **X-Frame-Options** | Prevent clickjacking | `DENY` |
| **X-Content-Type-Options** | Prevent MIME sniffing | `nosniff` |
| **X-XSS-Protection** | Enable XSS filter | `1; mode=block` |
| **Referrer-Policy** | Control referrer info | `strict-origin` |
| **Permissions-Policy** | Control features | `camera=(), microphone=()` |

---

## 🛠️ HTTP Investigation Script

```bash
#!/bin/bash
# HTTP/HTTPS INVESTIGATION

URL=$1

if [ -z "$URL" ]; then
    echo "Usage: $0 <url>"
    echo "Example: $0 https://example.com"
    exit 1
fi

echo "=== HTTP/HTTPS INVESTIGATION: $URL ==="
echo ""

# 1. HTTP Headers
echo "[1] HTTP Headers:"
curl -I $URL 2>/dev/null
echo ""

# 2. Check SSL/TLS Certificate
echo "[2] SSL/TLS Certificate:"
echo | openssl s_client -connect $(echo $URL | cut -d'/' -f3):443 -servername $(echo $URL | cut -d'/' -f3) 2>/dev/null | openssl x509 -text | head -20
echo ""

# 3. Check SSL Chain
echo "[3] SSL Chain:"
openssl s_client -connect $(echo $URL | cut -d'/' -f3):443 -showcerts -servername $(echo $URL | cut -d'/' -f3) 2>/dev/null | grep -E "subject=|issuer="
echo ""

# 4. Check for Security Headers
echo "[4] Security Headers:"
curl -I $URL 2>/dev/null | grep -E "Strict-Transport-Security|Content-Security-Policy|X-Frame-Options|X-Content-Type-Options"
echo ""

# 5. Check Server Type
echo "[5] Server Type:"
curl -I $URL 2>/dev/null | grep "Server:"
```

---

## 🎯 HTTP-Based Attacks

### 1. Man-in-the-Middle (MITM)

```
┌─────────────────────────────────────────────────────────────┐
│                  MAN-IN-THE-MIDDLE ATTACK                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  WITHOUT HTTPS:                                             │
│  User ────────> Attacker ────────> Server                   │
│  (plaintext)   (reads/modified)   (plaintext)               │
│                                                             │
│  WITH HTTPS:                                                │
│  User ══════════════════════════════════════> Server        │
│  (encrypted)                              (encrypted)       │
│                                                             │
│  MITM can:                                                  │
│  • Read all your data                                       │
│  • Modify responses                                         │
│  • Steal credentials                                        │
│  • Inject malware                                           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2. SSL Stripping

```bash
# Attacker downgrades HTTPS to HTTP
# User thinks they're on HTTPS, but traffic is plain HTTP

# Detection: Check for HTTPS redirect
curl -I http://example.com
# Should show: 301 Moved Permanently → https://example.com
```

### 3. Certificate Attacks

```
┌─────────────────────────────────────────────────────────────┐
│                 CERTIFICATE ATTACKS                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. Self-Signed Certificates                                │
│     • Not trusted by browsers                               │
│     • User sees warning, may click "Proceed"                │
│                                                             │
│  2. Expired Certificates                                    │
│     • Browser shows security warning                        │
│     • May indicate compromised server                       │
│                                                             │
│  3. Wrong Domain Certificate                                │
│     • Certificate doesn't match domain                      │
│     • Browser shows error                                   │
│                                                             │
│  4. Compromised CA                                          │
│     • Attacker obtains cert from trusted CA                 │
│     • Can perform MITM on any site                          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 🧪 Hands-On Exercises

```bash
# Exercise 1: Check HTTP headers
curl -I http://example.com
curl -I https://google.com

# Exercise 2: Check SSL certificate
echo | openssl s_client -connect google.com:443 2>/dev/null | openssl x509 -text

# Exercise 3: Check certificate chain
openssl s_client -connect google.com:443 -showcerts 2>/dev/null | grep -E "subject=|issuer="

# Exercise 4: Check security headers
curl -I https://example.com | grep -E "Strict-Transport|Content-Security|X-Frame"

# Exercise 5: Test HTTP to HTTPS redirect
curl -I http://example.com

# Exercise 6: Check cipher suites
nmap --script ssl-enum-ciphers -p 443 example.com

# Exercise 7: Test SSL/TLS versions
# Check which TLS versions are supported
```

---

## 🛡️ HTTP Security Best Practices

| Practice | Description |
|----------|-------------|
| **Always use HTTPS** | Redirect HTTP to HTTPS |
| **HSTS Header** | Force browsers to use HTTPS |
| **Secure Cookies** | Use `Secure` and `HttpOnly` flags |
| **CSP Header** | Prevent XSS attacks |
| **X-Frame-Options** | Prevent clickjacking |
| **Regular cert renewal** | Don't let certificates expire |
| **Strong ciphers** | Disable weak SSL/TLS versions |

```bash
# Example: Configure HTTPS redirect in nginx
server {
    listen 80;
    server_name example.com;
    return 301 https://$server_name$request_uri;
}

# Security headers
add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
add_header X-Frame-Options "DENY" always;
add_header X-Content-Type-Options "nosniff" always;
```

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| HTTP | Port 80, plain text, insecure |
| HTTPS | Port 443, encrypted, secure |
| SSL/TLS | Encrypts HTTP traffic |
| Certificates | Verify server identity |
| HSTS | Forces HTTPS usage |
| Security Headers | Protect against web attacks |
| Always use HTTPS | Especially for sensitive data |

---

<div align="center">

**⬅️ Previous:** [DNS](../04_DNS/README.md) | **➡️ Next:** [Routing](../06_Routing/README.md)

</div>
