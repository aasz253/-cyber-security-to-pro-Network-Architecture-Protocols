# 🔥 DAY 3: Network Architecture & Protocols

<div align="center">

![Network Architecture](https://img.shields.io/badge/NETWORK-ARCHITECTURE-red?style=for-the-badge)
![Protocols](https://img.shields.io/badge/PROTOCOLS-blue?style=for-the-badge)
![Cyber Security](https://img.shields.io/badge/CYBER-SECURITY-green?style=for-the-badge)

![Day](https://img.shields.io/badge/DAY-3-orange?style=for-the-badge)
![Level](https://img.shields.io/badge/LEVEL-INTERMEDIATE-yellow?style=for-the-badge)

</div>

---

## 📚 Learning Path Overview

```
🎯 DAY 3: Network Architecture & Protocols
│
├── 📁 01_TCP_IP_Model/        → The 4-layer foundation every hacker must know
├── 📁 02_IP_Addressing/       → Your digital location & network math
├── 📁 03_Ports/               → The doors to your system
├── 📁 04_DNS/                 → The internet's phonebook
├── 📁 05_HTTP_HTTPS/          → The web's protocol (secure vs insecure)
├── 📁 06_Routing/             → How data travels across networks
└── 📁 scripts/               → Ready-to-use investigation tools
```

---

## 🧠 Core Concepts

### 🏗️ TCP/IP Model (The Foundation)

```
┌─────────────────────────────────────────────────────────────┐
│  4. APPLICATION LAYER  │  HTTP, HTTPS, DNS, FTP, SSH, SMTP │
├────────────────────────┼─────────────────────────────────────┤
│  3. TRANSPORT LAYER    │  TCP (Reliable), UDP (Fast)        │
├────────────────────────┼─────────────────────────────────────┤
│  2. INTERNET LAYER     │  IP, ICMP, ARP (Routing)           │
├────────────────────────┼─────────────────────────────────────┤
│  1. LINK LAYER         │  Ethernet, Wi-Fi (Physical)        │
└────────────────────────┴─────────────────────────────────────┘
```

### 🎯 Cyber Relevance by Layer

| Layer | Attack Type | Example |
|-------|-------------|---------|
| **Layer 7** (Application) | Web Attacks | SQL Injection, XSS, CSRF |
| **Layer 4** (Transport) | Port Attacks | Port Scanning, SYN Floods |
| **Layer 3** (Internet) | Network Attacks | IP Spoofing, Routing Attacks |
| **Layer 2** (Link) | Local Attacks | ARP Poisoning, MAC Flooding |

---

## 🛠️ Hands-On Tools

| Tool | Purpose | File |
|------|---------|------|
| 🔍 IP Investigation | Find your IP, gateway, DNS | `scripts/ip_investigation.sh` |
| 🔌 Port Scanner | Scan common ports on targets | `scripts/port_scanner.sh` |
| 🌐 DNS Investigation | Enumerate DNS records | `scripts/dns_investigation.sh` |
| 🌐 HTTP Investigation | Analyze web security headers | `scripts/http_investigation.sh` |
| 🛤️ Routing Investigation | Trace packet paths | `scripts/routing_investigation.sh` |

---

## 📋 Quick Reference

### 🔢 Port Numbers to Memorize

| Port | Service | Security Risk |
|------|---------|---------------|
| 21 | FTP | ⚠️ Insecure - Plain text |
| 22 | SSH | ✅ Secure - Encrypted |
| 23 | Telnet | 🔴 Very Insecure |
| 25 | SMTP | ⚠️ Email - Can be intercepted |
| 53 | DNS | ⚠️ DNS Spoofing possible |
| 80 | HTTP | ⚠️ Unencrypted web traffic |
| 443 | HTTPS | ✅ Secure web traffic |
| 445 | SMB | 🔴 Common attack vector |
| 3306 | MySQL | 🔴 Database exposed |
| 3389 | RDP | 🔴 Remote desktop brute force |

### 🏠 Private IP Ranges

| Range | CIDR | Use Case |
|-------|------|----------|
| `10.0.0.0 - 10.255.255.255` | `/8` | Large enterprise |
| `172.16.0.0 - 172.31.255.255` | `/12` | Medium networks |
| `192.168.0.0 - 192.168.255.255` | `/16` | Home/Small office |

### 🌐 DNS Record Types

| Record | Purpose | Example |
|--------|---------|---------|
| **A** | IPv4 address | `192.168.1.1` |
| **AAAA** | IPv6 address | `2001:db8::1` |
| **CNAME** | Alias/Redirect | `www → example.com` |
| **MX** | Mail server | `mail.example.com` |
| **NS** | Name server | `ns1.example.com` |
| **TXT** | Text data (SPF/DKIM) | `"v=spf1 include:..."` |

---

## 🎯 Learning Objectives

By the end of Day 3, you will be able to:

- [ ] Explain the TCP/IP model and its 4 layers
- [ ] Identify IP classes and private IP ranges
- [ ] Scan and analyze open ports on a target
- [ ] Perform DNS enumeration and investigation
- [ ] Analyze HTTP/HTTPS security headers
- [ ] Trace network routes and understand TTL
- [ ] Use bash scripts for network reconnaissance

---

## 🚀 Getting Started

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run IP Investigation
./scripts/ip_investigation.sh

# Scan ports on a target
./scripts/port_scanner.sh <target_ip>

# Investigate DNS records
./scripts/dns_investigation.sh <domain>

# Analyze HTTP security
./scripts/http_investigation.sh <url>

# Trace network routes
./scripts/routing_investigation.sh <target>
```

---

## ⚠️ Legal Disclaimer

> **These tools are for EDUCATIONAL PURPOSES ONLY.**
> Always obtain proper authorization before scanning networks you don't own.
> Unauthorized scanning is illegal in most jurisdictions.

---

<div align="center">

**🔥 CONTINUE YOUR JOURNEY →**

[Day 4: Network Security Fundamentals](../Day4_Network_Security/)

---

*Built with ❤️ for Cyber Security Learning*

![Visitors](https://api.visitorbadge.io/api/visitors?path=github.com%2Fyourusername%2Flinux-cyber-journey&countColor=%2337d67a&style=flat-square)

</div>
