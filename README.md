# 🐧 Linux Cyber Security Mastery Journey

<p align="center">
  <img src="https://user-images.githubusercontent.com/73097560/115834477-dbab4500-a447-11eb-908a-139a6edaec5c.gif" alt="Hacking Animation" width="600">
</p>

> *"The quieter you become, the more you can hear." — Kali Linux Philosophy*

## 📸 My Lab Setup

<p align="center">
  <img src="Screenshot_2026-07-10_08_13_51.png" alt="My Kali Linux Lab" width="700">
</p>

---

## 📌 Overview

This repository documents my **hands-on Linux cybersecurity journey** — from absolute beginner to network reconnaissance. All exercises were performed on **Kali Linux (bare metal)** in a real-world network environment.

---

## 🎯 What I've Mastered

### 1️⃣ Linux Command Line Fundamentals
- **Navigation**: `pwd`, `ls -la`, `cd`
- **File Operations**: `cat`, `less`, `head`, `tail -f`
- **Searching**: `grep`, `find`, recursive searches
- **Permissions**: `chmod`, understanding `rwx`

### 2️⃣ Network Reconnaissance (The Linux Way)
- **IP Discovery**: `ip a`, `ifconfig`
- **Network Mapping**: Ping sweeps with bash loops
- **Port Scanning**: `nc -zv`, manual port probes
- **ARP Analysis**: Understanding MAC addresses, duplicate responses

### 3️⃣ Custom Tool Building
- **Bash Ping Sweeper**: Scanned 1024 hosts in 5 seconds
- **Port Scanner**: Automated service discovery
- **Network Mapper**: Pure bash, no external tools

### 4️⃣ Advanced Network Concepts
- **Proxy ARP Detection**: Finding network obfuscation
- **TTL Analysis**: OS fingerprinting (Windows vs Linux)
- **Passive Reconnaissance**: Using `tcpdump` for real traffic
- **Banner Grabbing**: `curl -I`, `nc` for service enumeration

---

## 📊 Real-World Experience

**Network Configuration Discovered:**
- **Subnet**: `/22` (1024 hosts)
- **Gateway**: `192.168.180.1`
- **Router**: MikroTik Routerboard (MAC: `04:f4:1c:e7:10:6f`)
- **TTL Mangling**: TTL=1 (OS fingerprinting protection)
- **Proxy ARP**: Router responds for ALL IPs

**Challenges Overcome:**
- ✅ Ghost hosts (IPs responding to ping but no TCP)
- ✅ TTL rewriting (hidden OS fingerprints)
- ✅ Massive ARP table (1024 "hosts" discovered)
- ✅ Network obfuscation techniques

---

## 🛠️ Tools & Techniques Used

| Tool | Purpose | Example |
|------|---------|---------|
| `ping` | Host discovery | `ping -c 1 192.168.180.1` |
| `arp` | MAC address mapping | `arp -a` |
| `nc` (netcat) | Port scanning | `nc -zv 192.168.180.1 80` |
| `curl` | Banner grabbing | `curl -I http://192.168.180.1` |
| `nmap` | Advanced scanning | `nmap -sS -p 80,443 192.168.180.0/22` |
| `tcpdump` | Packet capture | `tcpdump -i wlan0 -n` |
| `bash` | Automation | Custom scan scripts |

---

## 🔧 My Custom Scripts

### Fast Ping Sweeper
```bash
#!/bin/bash
# Scan entire /22 subnet
for i in {180..183}; do
  for j in {0..255}; do
    ping -c 1 -W 1 192.168.$i.$j 2>/dev/null | grep "64 bytes" | cut -d" " -f4 | cut -d":" -f1 &
  done
done | sort -u > live_hosts.txt
```

### Port Scanner
```bash
#!/bin/bash
# Check common ports on live hosts
while read ip; do
  echo "------ $ip ------"
  for port in 80 443 22 21 23 445 3389; do
    nc -zv $ip $port 2>&1 | grep -v "refused" | grep -v "timed out"
  done
done < live_hosts.txt
```

---

## 📸 Key Commands Cheat Sheet

### Network Recon
```bash
# Find your IP
ip a | grep inet

# Find your gateway
ip route | grep default

# Scan local network (bash loop)
for i in {1..254}; do ping -c 1 -W 1 192.168.1.$i | grep "64 bytes" & done

# Check open ports
nc -zv 192.168.1.1 80 2>&1

# Grab web banner
curl -I http://192.168.1.1

# ARP cache
arp -a

# Passive listening
sudo tcpdump -i wlan0 -n -c 20
```

### File Operations
```bash
# Find files
find / -name "*.conf" 2>/dev/null

# Search inside files
grep -r "password" /var/log/

# Live log monitoring
tail -f /var/log/syslog
```

### Process Management
```bash
# List all processes
ps aux

# Find specific processes
ps aux | grep python

# Kill a process
kill -9 PID
```

---

## 🧠 Lessons Learned

### 1. Active Scanning Isn't Always Enough
- Hosts can block ICMP (ping)
- TTL can be mangled to hide OS
- Proxy ARP can hide real network topology

### 2. Multiple Recon Techniques Are Essential
- Ping sweeps → ARP analysis → Port scans → Passive sniffing
- Each technique reveals different information
- Combine methods for full picture

### 3. Bash is Powerful
- Can build custom tools quickly
- No external dependencies needed
- Perfect for automation and scripting

### 4. Understanding Network Stack is Critical
- ARP operates at Layer 2
- ICMP can be filtered
- TCP handshake reveals services

---

## 📚 Resources
- [Kali Linux Official](https://www.kali.org/)
- [Linux Command Line Tutorial](https://linuxcommand.org/)
- [Nmap Documentation](https://nmap.org/book/)
- [Bash Scripting Guide](https://www.gnu.org/software/bash/manual/)

---

## 🏁 Next Steps
- [ ] Web application pentesting
- [ ] Metasploit framework
- [ ] Wireshark packet analysis
- [ ] Buffer overflow exploitation
- [ ] CTF challenges

---

## 📝 License

This repository is for educational purposes only. Always ensure you have proper authorization before scanning networks.

---

*"In the world of cybersecurity, the best defense is a good offense — and the best offense starts with Linux."*

⭐ Star this repo if you found it helpful!# linux-cyber-journey
