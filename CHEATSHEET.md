# Linux Cyber Commands Cheat Sheet

## Network Recon
| Command | Description |
|---------|-------------|
| `ip a` | Show all IP addresses |
| `ip route` | Show routing table |
| `ping -c 4 8.8.8.8` | Test connectivity |
| `arp -a` | Show ARP cache |
| `ss -tulpn` | Show listening ports |
| `nc -zv IP PORT` | Test port connectivity |
| `curl -I URL` | Grab HTTP headers |
| `tcpdump -i eth0 -n` | Capture packets |

## File Operations
| Command | Description |
|---------|-------------|
| `ls -la` | List all files with details |
| `grep -r "text" /path` | Recursive search |
| `find / -name "*.conf"` | Find files by name |
| `tail -f /var/log/syslog` | Live log monitoring |
| `chmod +x file.sh` | Make executable |

## Process Management
| Command | Description |
|---------|-------------|
| `ps aux` | All processes |
| `ps aux | grep process` | Find process |
| `kill -9 PID` | Force kill |
| `sudo !!` | Re-run with sudo |

## Network Scanning
| Command | Description |
|---------|-------------|
| `nmap -sn 192.168.1.0/24` | Ping sweep |
| `nmap -sS -p 80,443 192.168.1.1` | SYN scan |
| `nmap -sV -p- 192.168.1.1` | Version scan |

## Useful One-Liners
```bash
# Find all live hosts (bash loop)
for i in {1..254}; do ping -c 1 -W 1 192.168.1.$i | grep "64 bytes" & done

# Scan for web servers
for i in {1..254}; do nc -zv 192.168.1.$i 80 2>&1 | grep "open" & done

# Extract IPs from log
grep -oE "\b([0-9]{1,3}\.){3}[0-9]{1,3}\b" access.log

# Find all listening ports
ss -tulpn | grep LISTEN
```