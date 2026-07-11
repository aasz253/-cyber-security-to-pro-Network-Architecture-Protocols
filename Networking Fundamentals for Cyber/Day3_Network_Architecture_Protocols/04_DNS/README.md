# 🌐 DNS - The Internet's Phonebook

<div align="center">

![DNS](https://img.shields.io/badge/DNS-NAME--RESOLUTION-blue?style=for-the-badge)
![Enumeration](https://img.shields.io/badge/ENUMERATION-CRITICAL-red?style=for-the-badge)

</div>

---

## 📖 What is DNS?

**DNS** (Domain Name System) translates human-readable domain names (like `google.com`) into IP addresses (like `142.250.80.46`). It's the **internet's phonebook**.

> **"Without DNS, you'd have to remember IP addresses for every website."**

---

## 🔄 How DNS Works

```
┌─────────────────────────────────────────────────────────────────┐
│                    DNS RESOLUTION PROCESS                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Step 1: Browser Cache                                          │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  User types: www.example.com                             │   │
│  │  Browser checks: "Have I visited this before?"          │   │
│  │  ✅ Found? → Use cached IP                              │   │
│  │  ❌ Not found? → Continue to Step 2                     │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 2: OS Cache (/etc/hosts)                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  Check local hosts file: /etc/hosts                     │   │
│  │  ✅ Found? → Use that IP                               │   │
│  │  ❌ Not found? → Continue to Step 3                     │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 3: DNS Resolver (ISP or configured)                      │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  Query configured DNS server (e.g., 8.8.8.8)           │   │
│  │  ✅ Found in cache? → Return IP                        │   │
│  │  ❌ Not found? → Continue to Step 4                     │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 4: Root DNS Servers                                       │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  13 root servers worldwide (a.root-servers.net)         │   │
│  │  Root server: "I don't know, but ask .com TLD server"   │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 5: TLD Server (.com, .org, .net)                         │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  TLD server: "I don't know, but ask example.com NS"     │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 6: Authoritative DNS Server                               │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  Authoritative server: "The IP is 93.184.216.34"        │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  Step 7: IP Returned to Browser                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  Browser connects to 93.184.216.34                      │   │
│  │  Website loads! 🎉                                     │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📊 DNS Record Types

| Record | Purpose | Example | TTL |
|--------|---------|---------|-----|
| **A** | Maps domain to IPv4 | `example.com → 93.184.216.34` | Variable |
| **AAAA** | Maps domain to IPv6 | `example.com → 2606:2800:220:1:...` | Variable |
| **CNAME** | Alias/redirect | `www.example.com → example.com` | Variable |
| **MX** | Mail server | `example.com → mail.example.com` | Variable |
| **NS** | Name server | `example.com → ns1.example.com` | Variable |
| **TXT** | Text data (SPF/DKIM) | `"v=spf1 include:..."` | Variable |
| **SOA** | Start of Authority | Zone metadata | Variable |
| **PTR** | Reverse DNS | `34.216.184.93 → example.com` | Variable |
| **SRV** | Service location | `_sip._tcp.example.com` | Variable |

---

## 🔍 DNS Enumeration Techniques

### 1. Basic DNS Lookup

```bash
# A Record (IPv4)
dig example.com A

# AAAA Record (IPv6)
dig example.com AAAA

# MX Records (Mail servers)
dig example.com MX

# NS Records (Name servers)
dig example.com NS

# TXT Records (SPF, DKIM)
dig example.com TXT

# CNAME Records (Aliases)
dig example.com CNAME

# Any record
dig example.com ANY
```

### 2. DNS Trace

```bash
# Follow the full DNS resolution path
dig +trace example.com

# This shows each step from root → TLD → authoritative
```

### 3. Reverse DNS

```bash
# Find domain from IP
dig -x 93.184.216.34

# Or use host command
host 93.184.216.34
```

### 4. DNS Brute Force

```bash
# Enumerate subdomains
for sub in www mail ftp vpn admin test dev staging; do
    dig +short $sub.example.com
done
```

---

## 🛠️ DNS Investigation Script

```bash
#!/bin/bash
# DNS INVESTIGATION TOOL

DOMAIN=$1

if [ -z "$DOMAIN" ]; then
    echo "Usage: $0 <domain>"
    exit 1
fi

echo "=== DNS INVESTIGATION: $DOMAIN ==="
echo ""

# 1. A Record
echo "[1] A Records (IPv4):"
dig +short $DOMAIN A
echo ""

# 2. AAAA Record
echo "[2] AAAA Records (IPv6):"
dig +short $DOMAIN AAAA
echo ""

# 3. MX Records
echo "[3] MX Records (Mail):"
dig +short $DOMAIN MX
echo ""

# 4. NS Records
echo "[4] NS Records (Name Servers):"
dig +short $DOMAIN NS
echo ""

# 5. CNAME Records
echo "[5] CNAME Records (Aliases):"
dig +short $DOMAIN CNAME
echo ""

# 6. TXT Records (SPF, DKIM)
echo "[6] TXT Records:"
dig +short $DOMAIN TXT
echo ""

# 7. WHOIS Information
echo "[7] WHOIS Information:"
whois $DOMAIN | grep -E "Domain Name|Registrar|Creation Date|Expiration Date" | head -10
echo ""

# 8. DNS Trace
echo "[8] DNS Trace:"
dig +trace $DOMAIN | head -20
```

---

## 🎯 DNS-Based Attacks

### 1. DNS Spoofing/Poisoning

```
┌─────────────────────────────────────────────────────────────┐
│                  DNS SPOOFING ATTACK                        │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NORMAL:                                                    │
│  User → DNS Server → "What's IP of bank.com?"              │
│  User ← DNS Server ← 192.168.1.100 (correct)               │
│  User → Bank website (real)                                 │
│                                                             │
│  POISONED:                                                  │
│  User → DNS Server → "What's IP of bank.com?"              │
│  Attacker → DNS Server → "bank.com is 10.0.0.1" (FAKE!)    │
│  User ← DNS Server ← 10.0.0.1 (wrong!)                     │
│  User → Phishing site (attacker's)                          │
│                                                             │
│  RESULT: User thinks they're on real site, but it's fake!  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2. DNS Amplification Attack

```
┌─────────────────────────────────────────────────────────────┐
│                DNS AMPLIFICATION                            │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Step 1: Attacker sends small DNS query to open resolver    │
│          Source IP: VICTIM's IP (spoofed)                   │
│          Query: "ANY example.com" (small packet)            │
│                                                             │
│  Step 2: Open resolver sends LARGE response to VICTIM       │
│          Response: Full zone data (much larger)              │
│                                                             │
│  Step 3: Repeat with thousands of open resolvers            │
│                                                             │
│  AMPLIFICATION FACTOR: 50-100x                              │
│  Small request → HUGE response → VICTIM overwhelmed         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 3. DNS Tunneling

```bash
# DNS tunneling encodes data in DNS queries
# Used for: Data exfiltration, C2 communication

# Example: Encoding data in subdomain
# data.evil.com → attacker's DNS server
# The subdomain contains encoded data

# Detection: Look for unusual DNS query patterns
# - High volume of TXT queries
# - Unusually long subdomain names
# - Queries to unusual TLDs
```

---

## 🧪 Hands-On Exercises

```bash
# Exercise 1: Basic DNS lookup
dig google.com
dig google.com MX
dig google.com NS

# Exercise 2: DNS trace
dig +trace google.com

# Exercise 3: Find DNS servers for a domain
dig example.com NS +short

# Exercise 4: Check DNS propagation
# Use online tools: dnschecker.org

# Exercise 5: Reverse DNS
dig -x 8.8.8.8

# Exercise 6: DNS security check
# Check for DNSSEC
dig example.com +dnssec

# Exercise 7: Check for DNS over HTTPS
# Modern browsers use DoH - check your browser settings
```

---

## 🛡️ DNS Security Best Practices

| Practice | Description |
|----------|-------------|
| **Use DNSSEC** | Sign your DNS records to prevent spoofing |
| **Enable DoH/DoT** | Use DNS over HTTPS/TLS for encryption |
| **Monitor DNS logs** | Watch for suspicious query patterns |
| **Use reputable resolvers** | 8.8.8.8, 1.1.1.1, 9.9.9.9 |
| **Rate limiting** | Prevent DNS amplification attacks |
| **DNS filtering** | Block known malicious domains |

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| DNS Purpose | Translates domain names to IP addresses |
| Resolution | Browser → OS → Resolver → Root → TLD → Authoritative |
| Key Records | A, AAAA, CNAME, MX, NS, TXT |
| Attack Types | Spoofing, Amplification, Tunneling |
| Tools | dig, host, nslookup, whois |
| Security | DNSSEC, DoH/DoT, logging |

---

<div align="center">

**⬅️ Previous:** [Ports](../03_Ports/README.md) | **➡️ Next:** [HTTP/HTTPS](../05_HTTP_HTTPS/README.md)

</div>
