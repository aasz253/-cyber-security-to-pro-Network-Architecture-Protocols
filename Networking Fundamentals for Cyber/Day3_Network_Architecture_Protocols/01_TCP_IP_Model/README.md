# 🏗️ TCP/IP Model - The Foundation

<div align="center">

![Layer](https://img.shields.io/badge/LAYER-4--LAYER--MODEL-blue?style=for-the-badge)
![Foundation](https://img.shields.io/badge/FOUNDATION-ESSENTIAL-red?style=for-the-badge)

</div>

---

## 📖 What is the TCP/IP Model?

The **TCP/IP Model** is the fundamental communication framework of the internet. Unlike the OSI model (7 layers), TCP/IP uses **4 practical layers** that real networking implements.

> **"If you understand TCP/IP, you understand how the internet works."**

---

## 🏛️ The 4 Layers

```
┌─────────────────────────────────────────────────────────────────┐
│                     TCP/IP MODEL                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  LAYER 4: APPLICATION                                   │   │
│  │  ─────────────────────────────────────────────────────  │   │
│  │  • HTTP/HTTPS  • DNS  • FTP  • SSH  • SMTP  • SNMP     │   │
│  │  • DHCP  • Telnet  • LDAP  • Kerberos                  │   │
│  │                                                         │   │
│  │  🎯 CYBER RELEVANCE: WHERE MOST ATTACKS HAPPEN!        │   │
│  │  • SQL Injection  • XSS  • CSRF  • Session Hijacking   │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  LAYER 3: TRANSPORT                                     │   │
│  │  ─────────────────────────────────────────────────────  │   │
│  │  • TCP (Reliable, Connection-oriented)                  │   │
│  │  • UDP (Fast, Connectionless)                           │   │
│  │                                                         │   │
│  │  🎯 CYBER RELEVANCE: PORT-BASED ATTACKS                │   │
│  │  • Port Scanning  • SYN Floods  • UDP Floods           │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  LAYER 2: INTERNET                                      │   │
│  │  ─────────────────────────────────────────────────────  │   │
│  │  • IP (IPv4/IPv6)  • ICMP  • ARP  • IGMP              │   │
│  │                                                         │   │
│  │  🎯 CYBER RELEVANCE: NETWORK-LEVEL ATTACKS             │   │
│  │  • IP Spoofing  • Routing Attacks  • ICMP Floods       │   │
│  └─────────────────────────────────────────────────────────┘   │
│                              ↓                                  │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │  LAYER 1: LINK (Network Interface)                      │   │
│  │  ─────────────────────────────────────────────────────  │   │
│  │  • Ethernet  • Wi-Fi  • PPP  • Frame Relay             │   │
│  │                                                         │   │
│  │  🎯 CYBER RELEVANCE: LOCAL NETWORK ATTACKS             │   │
│  │  • ARP Poisoning  • MAC Flooding  • VLAN Hopping       │   │
│  └─────────────────────────────────────────────────────────┘   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔄 TCP vs UDP - The Transport Battle

```
┌─────────────────────────────────────────────────────────────────┐
│                    TCP vs UDP COMPARISON                         │
├──────────────────────┬──────────────────────────────────────────┤
│        TCP           │              UDP                         │
├──────────────────────┼──────────────────────────────────────────┤
│ ✅ Reliable          │ ⚡ Fast                                  │
│ ✅ Ordered           │ ❌ Unordered                            │
│ ✅ Error-checked     │ ❌ No error checking                    │
│ ✅ Connection-based  │ ❌ Connectionless                       │
│ ❌ Slower            │ ⚡ Faster                               │
│ ❌ More overhead     │ ⚡ Less overhead                        │
├──────────────────────┼──────────────────────────────────────────┤
│ USE CASES:           │ USE CASES:                              │
│ • Web browsing       │ • DNS queries                           │
│ • File transfer      │ • Video streaming                       │
│ • Email              │ • Online gaming                         │
│ • SSH                │ • VoIP                                  │
└──────────────────────┴──────────────────────────────────────────┘
```

### 🔍 The TCP 3-Way Handshake

```
    CLIENT                          SERVER
      │                               │
      │──── SYN (seq=x) ────────────>│  "Hey, I want to connect"
      │                               │
      │<─── SYN-ACK (seq=y, ack=x+1) ─│  "Okay, I acknowledge"
      │                               │
      │──── ACK (ack=y+1) ──────────>│  "Connection established!"
      │                               │
      │        🔗 CONNECTION OPEN     │
```

> **⚠️ Cyber Note:** The SYN flood attack exploits this handshake by sending many SYN packets without completing the ACK, overwhelming the server.

---

## 🎯 Attack Examples by Layer

### Layer 7 (Application) Attacks

```bash
# Example: SQL Injection (Application Layer)
# Vulnerable URL:
https://example.com/users?id=1' OR '1'='1

# What happens:
# The database receives: SELECT * FROM users WHERE id='1' OR '1'='1'
# This returns ALL users (bypasses authentication)
```

### Layer 4 (Transport) Attacks

```bash
# Example: SYN Flood Attack
# Attacker sends thousands of SYN packets without completing handshake
# Server allocates resources for each connection → Resource exhaustion

# Detection: Look for many half-open connections
netstat -ant | grep SYN_RECV | wc -l
```

### Layer 3 (Internet) Attacks

```bash
# Example: IP Spoofing
# Attacker forges source IP address to impersonate trusted host
# Useful for: Bypassing IP-based authentication, DDoS amplification

# Detection: Check for packets with impossible source IPs
tcpdump -n 'src net 10.0.0.0/8 and not src host 10.0.0.1'
```

### Layer 2 (Link) Attacks

```bash
# Example: ARP Poisoning
# Attacker sends fake ARP replies to associate their MAC with gateway IP
# Traffic flows through attacker (Man-in-the-Middle)

# Detection: Check for duplicate IPs or MAC changes
arp -a
```

---

## 🧪 Hands-On Exercise

```bash
# Try this yourself:

# 1. See which layer different tools operate at
ping 8.8.8.8          # Layer 3 (ICMP)
traceroute google.com # Layer 3 (TTL)
curl http://example.com # Layer 7 (HTTP)
nmap -sT target       # Layer 4 (TCP)

# 2. Use tcpdump to see all layers in action
sudo tcpdump -i eth0 -v

# 3. Analyze a packet with all layers
sudo tcpdump -i eth0 -w capture.pcap
# Then open in Wireshark to see each layer
```

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| TCP/IP Layers | 4 layers (Application, Transport, Internet, Link) |
| TCP | Reliable, slow, connection-oriented |
| UDP | Fast, unreliable, connectionless |
| Layer 7 | Where most web attacks happen |
| Layer 4 | Port scanning and floods |
| Layer 3 | IP-based attacks |
| Layer 2 | Local network attacks |

---

<div align="center">

**⬅️ Previous:** [Back to Day 3 Overview](../README.md) | **➡️ Next:** [IP Addressing](../02_IP_Addressing/README.md)

</div>
