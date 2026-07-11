# 🔌 Ports - The Doors to Your System

<div align="center">

![Ports](https://img.shields.io/badge/PORTS-ESSENTIAL-orange?style=for-the-badge)
![Scanning](https://img.shields.io/badge/PORT--SCANNING-CRITICAL-red?style=for-the-badge)

</div>

---

## 📖 What is a Port?

A **port** is a logical endpoint for network communication. Think of it as a **door** on your computer - each service listens on a specific door (port).

> **"An IP address identifies a device, but ports identify the SERVICES running on it."**

---

## 🔢 Port Number Ranges

```
┌─────────────────────────────────────────────────────────────┐
│                    PORT NUMBER RANGES                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  WELL-KNOWN PORTS (0-1023)                                  │
│  ████████████████████████████████████████████               │
│  • HTTP (80)  • HTTPS (443)  • SSH (22)  • FTP (21)       │
│  • DNS (53)   • SMTP (25)   • Telnet (23)                 │
│  • ⚠️ REQUIRE ROOT/ADMIN ACCESS                            │
│                                                             │
│  REGISTERED PORTS (1024-49151)                              │
│  ████████████████████████████████████████████               │
│  • MySQL (3306)  • PostgreSQL (5432)  • RDP (3389)         │
│  • VNC (5900)    • HTTP Proxy (8080)  • Docker (2375)      │
│  • ⚠️ Assigned to specific applications                    │
│                                                             │
│  DYNAMIC/PRIVATE PORTS (49152-65535)                        │
│  ████████████████████████████████████████████               │
│  • Ephemeral ports (temporary)                              │
│  • Used by client applications                              │
│  • ⚠️ Automatically assigned by OS                         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Critical Ports to Memorize

### 📋 Port Reference Table

| Port | Protocol | Service | Security Risk | Notes |
|------|----------|---------|---------------|-------|
| **20** | TCP | FTP Data | ⚠️ Insecure | Data transfer channel |
| **21** | TCP | FTP Control | 🔴 Very Insecure | Plain text authentication |
| **22** | TCP | SSH | ✅ Secure | Encrypted remote access |
| **23** | TCP | Telnet | 🔴 Very Insecure | Never use! Plain text |
| **25** | TCP | SMTP | ⚠️ Can be insecure | Email sending |
| **53** | TCP/UDP | DNS | ⚠️ Vulnerable | DNS spoofing attacks |
| **80** | TCP | HTTP | ⚠️ Unencrypted | Web traffic |
| **110** | TCP | POP3 | ⚠️ Insecure | Email retrieval |
| **123** | UDP | NTP | ⚠️ Can be abused | Time synchronization |
| **143** | TCP | IMAP | ⚠️ Insecure | Email retrieval |
| **443** | TCP | HTTPS | ✅ Secure | Encrypted web traffic |
| **445** | TCP | SMB | 🔴 Dangerous | Windows file sharing |
| **993** | TCP | IMAPS | ✅ Secure | Encrypted IMAP |
| **995** | TCP | POP3S | ✅ Secure | Encrypted POP3 |
| **1433** | TCP | MSSQL | 🔴 Dangerous | Microsoft SQL Server |
| **3306** | TCP | MySQL | 🔴 Dangerous | Database exposed |
| **3389** | TCP | RDP | 🔴 Very Dangerous | Windows Remote Desktop |
| **5432** | TCP | PostgreSQL | 🔴 Dangerous | Database exposed |
| **5900** | TCP | VNC | 🔴 Dangerous | Remote desktop |
| **8080** | TCP | HTTP Alt | ⚠️ Common | Web proxy/alt HTTP |
| **8443** | TCP | HTTPS Alt | ⚠️ Common | Web proxy/alt HTTPS |

---

## 🔍 Port Scanning Techniques

### Types of Port Scans

```
┌─────────────────────────────────────────────────────────────┐
│                  PORT SCAN TYPES                            │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  1. TCP Connect Scan (-sT)                                  │
│     • Completes full 3-way handshake                        │
│     • Reliable but easily detected                         │
│     • Command: nmap -sT target                              │
│                                                             │
│  2. SYN Scan (-sS) - "Stealth Scan"                        │
│     • Half-open scan (doesn't complete handshake)           │
│     • Faster and harder to detect                           │
│     • Command: nmap -sS target (requires root)             │
│                                                             │
│  3. UDP Scan (-sU)                                          │
│     • Scans for UDP services                                │
│     • Slower than TCP scans                                 │
│     • Command: nmap -sU target                              │
│                                                             │
│  4. FIN Scan (-sF)                                          │
│     • Sends FIN packet without SYN                          │
│     • Bypasses some firewalls                               │
│     • Command: nmap -sF target                              │
│                                                             │
│  5. NULL Scan (-sN)                                         │
│     • Sends packets with no flags                            │
│     • Stealthy but unreliable                               │
│     • Command: nmap -sN target                              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 🛠️ Port Scanner Script

```bash
#!/bin/bash
# PORT SCANNER - Basic but effective

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "Usage: $0 <target_ip>"
    exit 1
fi

echo "=== PORT SCAN: $TARGET ==="
echo ""

# Common ports to scan
COMMON_PORTS="21 22 23 25 53 80 110 143 443 445 993 995 3306 3389 5432 5900 8080"

for port in $COMMON_PORTS; do
    timeout 1 bash -c "echo >/dev/tcp/$TARGET/$port" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✅ Port $port is OPEN"
    else
        echo "❌ Port $port is CLOSED/FILTERED"
    fi
done
```

---

## 🎯 Port-Based Attacks

### 1. SYN Flood Attack

```
┌─────────────────────────────────────────────────────────────┐
│                    SYN FLOOD ATTACK                         │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NORMAL TCP HANDSHAKE:                                      │
│  Client ──SYN──> Server                                     │
│  Client <──SYN-ACK── Server                                 │
│  Client ──ACK──> Server                                     │
│  ✅ Connection established                                  │
│                                                             │
│  SYN FLOOD:                                                 │
│  Attacker ──SYN──> Server                                   │
│  Attacker ──SYN──> Server                                   │
│  Attacker ──SYN──> Server                                   │
│  Attacker ──SYN──> Server (thousands!)                      │
│  ❌ Server allocates resources, waits for ACK               │
│  ❌ Resources exhausted → Denial of Service                 │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2. Port Scanning for Reconnaissance

```bash
# Attacker's reconnaissance workflow:

# Step 1: Discover live hosts
nmap -sn 192.168.1.0/24

# Step 2: Scan for open ports
nmap -sS -p- target_ip

# Step 3: Identify services
nmap -sV -p open_ports target_ip

# Step 4: Find vulnerabilities
nmap --script vuln target_ip
```

---

## 🧪 Hands-On Exercises

```bash
# Exercise 1: Check your own open ports
netstat -tuln                    # Show listening ports
ss -tuln                         # Modern alternative

# Exercise 2: Scan localhost
nmap localhost                    # Scan your own machine
nmap -sV localhost                # With version detection

# Exercise 3: Scan a range of ports
nmap -p 1-1000 target_ip         # Scan ports 1-1000
nmap -p 22,80,443 target_ip     # Scan specific ports

# Exercise 4: Service version detection
nmap -sV -p 22,80,443 target_ip # Detect service versions

# Exercise 5: Use the port scanner script
chmod +x scripts/port_scanner.sh
./scripts/port_scanner.sh 192.168.1.1
```

---

## 🛡️ Port Security Best Practices

| Practice | Description |
|----------|-------------|
| **Close unused ports** | Only open ports you actively use |
| **Use firewalls** | Configure iptables/ufw to filter traffic |
| **Change default ports** | Move SSH from 22 to non-standard port |
| **Monitor logs** | Watch for suspicious port activity |
| **Use VPN** | Tunnel traffic through encrypted channels |
| **Regular scanning** | Periodically scan for unexpected open ports |

```bash
# Quick firewall setup
sudo ufw enable                  # Enable UFW firewall
sudo ufw default deny incoming   # Block all incoming
sudo ufw default allow outgoing  # Allow all outgoing
sudo ufw allow ssh               # Allow SSH
sudo ufw allow 80/tcp           # Allow HTTP
sudo ufw allow 443/tcp          # Allow HTTPS
sudo ufw status                  # Check status
```

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| Port Range | 0-65535 (Well-known: 0-1023) |
| TCP | Reliable, connection-oriented |
| UDP | Fast, connectionless |
| Common Ports | 22 (SSH), 80 (HTTP), 443 (HTTPS) |
| Dangerous Ports | 23 (Telnet), 445 (SMB), 3389 (RDP) |
| Scanning | nmap is the industry standard |
| Security | Close unused ports, use firewalls |

---

<div align="center">

**⬅️ Previous:** [IP Addressing](../02_IP_Addressing/README.md) | **➡️ Next:** [DNS](../04_DNS/README.md)

</div>
