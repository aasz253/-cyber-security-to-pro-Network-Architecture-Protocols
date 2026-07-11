# 📍 IP Addressing - Your Digital Location

<div align="center">

![IP](https://img.shields.io/badge/IP--ADDRESSING-ESSENTIAL-green?style=for-the-badge)
![IPv4](https://img.shields.io/badge/IPv4-FUNDAMENTAL-blue?style=for-the-badge)

</div>

---

## 📖 What is an IP Address?

An **IP Address** (Internet Protocol Address) is a unique numerical identifier assigned to every device on a network. Think of it as your device's **digital home address**.

> **"Without an IP address, your device is invisible on the network."**

---

## 🔢 IPv4 Address Structure

```
┌─────────────────────────────────────────────────────────────┐
│                   IPv4 ADDRESS FORMAT                       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   Example: 192.168.1.100                                    │
│                                                             │
│   ┌─────────┬─────────┬─────────┬─────────┐               │
│   │  192    │  168    │    1    │  100    │               │
│   │ Octet 1 │ Octet 2 │ Octet 3 │ Octet 4 │               │
│   │ (8 bits)│ (8 bits)│ (8 bits)│ (8 bits)│               │
│   └─────────┴─────────┴─────────┴─────────┘               │
│                                                             │
│   Total: 32 bits = 4 octets = 4.3 billion addresses        │
│                                                             │
│   Format: N.N.N.N (where N = 0-255)                        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📊 IP Classes

| Class | First Octet Range | Default Mask | CIDR | Network Size | Use Case |
|-------|-------------------|--------------|------|--------------|----------|
| **A** | 1 - 126 | 255.0.0.0 | `/8` | 16.7M hosts | Large enterprise |
| **B** | 128 - 191 | 255.255.0.0 | `/16` | 65,534 hosts | Medium networks |
| **C** | 192 - 223 | 255.255.255.0 | `/24` | 254 hosts | Small networks |
| **D** | 224 - 239 | N/A | N/A | N/A | Multicast |
| **E** | 240 - 255 | N/A | N/A | N/A | Experimental |

---

## 🏠 Private IP Ranges (Not Routable on Internet)

```
┌─────────────────────────────────────────────────────────────┐
│              PRIVATE IP ADDRESS RANGES                      │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Class A:  10.0.0.0     - 10.255.255.255    (/8)          │
│            ████████████████████████████████                 │
│            16,777,216 addresses                             │
│                                                             │
│  Class B:  172.16.0.0   - 172.31.255.255    (/12)         │
│            ████████████████████████████████                 │
│            1,048,576 addresses                              │
│                                                             │
│  Class C:  192.168.0.0  - 192.168.255.255   (/16)         │
│            ████████████████████████████████                 │
│            65,536 addresses                                 │
│                                                             │
│  Loopback: 127.0.0.0    - 127.255.255.255   (/8)          │
│            (localhost - your own machine)                   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

> **⚠️ Security Note:** Private IPs are NOT routable on the internet. They require NAT (Network Address Translation) to access the internet.

---

## 🧮 Subnetting Basics

### What is a Subnet Mask?

A **subnet mask** divides an IP address into **network** and **host** portions.

```
IP Address:    192.168.1.100    = 11000000.10101000.00000001.01100100
Subnet Mask:   255.255.255.0    = 11111111.11111111.11111111.00000000
                           │
                           └── /24 (24 network bits, 8 host bits)
```

### CIDR Notation

| CIDR | Subnet Mask | # of Hosts | Example |
|------|-------------|------------|---------|
| `/8` | 255.0.0.0 | 16,777,214 | 10.0.0.0/8 |
| `/16` | 255.255.0.0 | 65,534 | 172.16.0.0/16 |
| `/24` | 255.255.255.0 | 254 | 192.168.1.0/24 |
| `/25` | 255.255.255.128 | 126 | 192.168.1.0/25 |
| `/26` | 255.255.255.192 | 62 | 192.168.1.0/26 |
| `/27` | 255.255.255.224 | 30 | 192.168.1.0/27 |
| `/30` | 255.255.255.252 | 2 | Point-to-point links |

---

## 🔍 IP Investigation Script

```bash
#!/bin/bash
# IP ADDRESS INVESTIGATION

echo "=== IP ADDRESS INVESTIGATION ==="
echo ""

# 1. Find your private IP
echo "[1] Your Private IP:"
ip a | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}'
echo ""

# 2. Find your public IP (external)
echo "[2] Your Public IP:"
curl -s ifconfig.me
echo ""
echo ""

# 3. Find your default gateway
echo "[3] Your Default Gateway:"
ip route | grep default | awk '{print $3}'
echo ""

# 4. Find your subnet mask
echo "[4] Your Subnet Mask:"
ip a | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | cut -d'/' -f2
echo ""

# 5. Calculate your network range
echo "[5] Your Network Range:"
ip a | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}'
echo ""

# 6. Find your DNS servers
echo "[6] Your DNS Servers:"
cat /etc/resolv.conf | grep nameserver | awk '{print $2}'
```

---

## 🎯 IP Addressing Attacks

### 1. IP Spoofing

```
┌─────────────────────────────────────────────────────────────┐
│                    IP SPOOFING                              │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NORMAL:                                                    │
│  Client (192.168.1.5) ──────────> Server                   │
│                                                             │
│  SPOOFED:                                                   │
│  Client (192.168.1.5) ───┐                                  │
│                           ├──> Server (thinks it's from     │
│  Attacker (10.0.0.1) ───┘      trusted host 192.168.1.1)   │
│                                                             │
│  USE BY ATTACKERS:                                          │
│  • Bypass IP-based authentication                          │
│  • Amplify DDoS attacks                                    │
│  • Evade detection                                         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2. ARP Poisoning

```
┌─────────────────────────────────────────────────────────────┐
│                   ARP POISONING                             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  NORMAL:                                                    │
│  PC ──────> "Who has 192.168.1.1?" ──────> Router          │
│  PC <────── "I'm 192.168.1.1" (AA:BB:CC:DD:EE:FF) <──────  │
│                                                             │
│  POISONED:                                                  │
│  PC ──────> "Who has 192.168.1.1?" ──────> Router          │
│  PC <────── "I'm 192.168.1" (Attacker's MAC) <──────────── │
│                                                             │
│  RESULT: All traffic flows through attacker!               │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 🧪 Hands-On Exercises

```bash
# Exercise 1: Find your network information
ip a                          # Show all interfaces
ip route show                 # Show routing table
cat /etc/resolv.conf          # Show DNS servers

# Exercise 2: Calculate subnet
# Given: 192.168.1.0/26
# Network: 192.168.1.0
# Broadcast: 192.168.1.63
# Usable: 192.168.1.1 - 192.168.1.62
# # of hosts: 62

# Exercise 3: Check ARP table
arp -a                        # Show ARP cache
ip neigh show                 # Modern ARP command

# Exercise 4: Detect duplicate IPs
# Install: sudo apt install arping
sudo arping -c 4 192.168.1.1  # Check if IP is in use
```

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| IPv4 Format | 32-bit, dotted decimal (N.N.N.N) |
| Private IPs | 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16 |
| Subnet Mask | Divides network vs host portion |
| CIDR | /8 = Class A, /16 = Class B, /24 = Class C |
| ARP | Maps IP addresses to MAC addresses |
| Security | IP spoofing and ARP poisoning are common attacks |

---

<div align="center">

**⬅️ Previous:** [TCP/IP Model](../01_TCP_IP_Model/README.md) | **➡️ Next:** [Ports](../03_Ports/README.md)

</div>
