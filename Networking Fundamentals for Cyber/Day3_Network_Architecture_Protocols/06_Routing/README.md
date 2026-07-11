# 🛤️ Routing - How Data Travels

<div align="center">

![Routing](https://img.shields.io/badge/ROUTING-NETWORK--PATH-blue?style=for-the-badge)
![Traceroute](https://img.shields.io/badge/TRACEROUTE-DIAGNOSTIC-green?style=for-the-badge)

</div>

---

## 📖 What is Routing?

**Routing** is the process of selecting the best path for network traffic to travel from source to destination. Think of it as the **GPS for data packets**.

> **"Every packet you send travels through multiple routers to reach its destination."**

---

## 🔑 Routing Concepts

### Key Terms

| Term | Definition | Example |
|------|------------|---------|
| **Default Gateway** | Router that connects to other networks | `192.168.1.1` |
| **Routing Table** | List of known networks and paths | `ip route show` |
| **TTL** (Time to Live) | Max hops before packet is discarded | 64, 128, 255 |
| **Hops** | Each router a packet passes through | `traceroute` count |
| **Static Route** | Manually configured route | Permanent path |
| **Dynamic Route** | Automatically learned route | OSPF, BGP |

---

## 🔄 How Routing Works

```
┌─────────────────────────────────────────────────────────────────┐
│                    ROUTING PROCESS                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  YOUR COMPUTER (192.168.1.5)                                    │
│  "I want to reach google.com (142.250.80.46)"                  │
│       │                                                         │
│       ▼                                                         │
│  DEFAULT GATEWAY (192.168.1.1)                                  │
│  "I don't know how to reach 142.250.80.46, let me check        │
│   my routing table..."                                          │
│       │                                                         │
│       ▼                                                         │
│  ROUTER 1 (ISP Router)                                          │
│  "I know 142.0.0.0/8 is via interface eth1"                    │
│       │                                                         │
│       ▼                                                         │
│  ROUTER 2 (Backbone Router)                                     │
│  "I know 142.250.0.0/16 is via next hop 10.0.0.1"             │
│       │                                                         │
│       ▼                                                         │
│  ROUTER 3 (Regional Router)                                     │
│  "I know 142.250.80.0/24 is directly connected"                │
│       │                                                         │
│       ▼                                                         │
│  GOOGLE SERVER (142.250.80.46)                                   │
│  "Packet received! Processing..."                               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔢 TTL (Time to Live)

TTL prevents packets from looping forever. Each router **decrements TTL by 1**. When TTL reaches 0, the packet is **discarded**.

### TTL Values by OS

| Initial TTL | Operating System |
|-------------|------------------|
| **64** | Linux, macOS, Unix |
| **128** | Windows (Vista/7/8/10/11) |
| **255** | Cisco/Network devices |
| **60** | Some Linux kernels |

```
┌─────────────────────────────────────────────────────────────────┐
│                    TTL IN ACTION                                │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Packet starts: TTL = 64 (Linux)                               │
│       │                                                         │
│       ▼ Router 1: TTL = 63                                     │
│       ▼ Router 2: TTL = 62                                     │
│       ▼ Router 3: TTL = 61                                     │
│       ▼ ...                                                     │
│       ▼ Router 10: TTL = 54                                    │
│       ▼ ...                                                     │
│       ▼ Router 63: TTL = 1                                     │
│       ▼ Router 64: TTL = 0 → DISCARDED! 💀                    │
│                                                                 │
│  "TTL expired in transit" ICMP message sent back               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🛠️ Routing Investigation Script

```bash
#!/bin/bash
# ROUTING INVESTIGATION

TARGET=$1

if [ -z "$TARGET" ]; then
    echo "Usage: $0 <target>"
    echo "Example: $0 google.com"
    exit 1
fi

echo "=== ROUTING INVESTIGATION: $TARGET ==="
echo ""

# 1. Show routing table
echo "[1] Routing Table:"
ip route show
echo ""

# 2. Traceroute (Number of hops)
echo "[2] Traceroute to $TARGET:"
traceroute -n $TARGET | head -10
echo ""

# 3. Ping with TTL detection
echo "[3] TTL Detection:"
ping -c 1 $TARGET | grep ttl
echo ""

# 4. MTR (Combined ping + traceroute)
echo "[4] MTR (If installed):"
which mtr >/dev/null 2>&1
if [ $? -eq 0 ]; then
    mtr -n -c 5 $TARGET
else
    echo "mtr not installed. Install with: sudo apt install mtr-tiny"
fi
```

---

## 🔍 Routing Table Explanation

```bash
# Example routing table output:
ip route show

# default via 192.168.1.1 dev eth0 proto dhcp metric 100
# 192.168.1.0/24 dev eth0 proto kernel scope link src 192.168.1.5 metric 100
```

| Column | Meaning |
|--------|---------|
| `default` | Default route (everything not matching) |
| `via 192.168.1.1` | Next hop router |
| `dev eth0` | Network interface |
| `proto dhcp` | How route was learned |
| `metric 100` | Route priority (lower = preferred) |
| `src 192.168.1.5` | Source IP for this route |

---

## 🎯 Routing Attacks

### 1. Route Hijacking

```
┌─────────────────────────────────────────────────────────────────┐
│                    ROUTE HIJACKING                              │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  NORMAL:                                                        │
│  Traffic: You → Router A → Router B → Destination              │
│                                                                 │
│  HIJACKED:                                                      │
│  Traffic: You → Router A → ATTACKER → Router B → Destination   │
│                                                                 │
│  HOW:                                                           │
│  • Attacker announces false BGP routes                         │
│  • Other routers update their tables                           │
│  • Traffic redirected through attacker                         │
│                                                                 │
│  IMPACT:                                                        │
│  • Man-in-the-Middle attacks                                   │
│  • Data interception                                           │
│  • DDoS amplification                                          │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### 2. ICMP Redirect

```bash
# Attacker sends ICMP redirect to poison routing table
# "Hey, use me as the gateway instead!"

# Detection:
# Look for unexpected ICMP redirects
sudo tcpdump -i eth0 icmp
```

### 3. TTL-Based Attacks

```bash
# Attacker manipulates TTL to:
# • Evade detection (TTL = 1 to avoid traceroute)
# • Bypass security devices
# • Perform OS fingerprinting

# Detection:
# Monitor for unusual TTL patterns
```

---

## 🧪 Hands-On Exercises

```bash
# Exercise 1: View your routing table
ip route show
route -n                    # Older command

# Exercise 2: Trace route to a destination
traceroute google.com
traceroute -n 8.8.8.8       # Skip DNS resolution

# Exercise 3: Check TTL
ping -c 1 google.com        # Look for ttl= in response
ping -c 1 8.8.8.8

# Exercise 4: Use MTR (better traceroute)
sudo apt install mtr-tiny
mtr google.com

# Exercise 5: Add a static route
sudo ip route add 10.0.0.0/8 via 192.168.1.254
ip route show               # Verify

# Exercise 6: Delete a route
sudo ip route del 10.0.0.0/8
ip route show               # Verify

# Exercise 7: Check default gateway
ip route | grep default
```

---

## 📊 Routing Protocols

| Protocol | Type | Use Case | Metric |
|----------|------|----------|--------|
| **RIP** | Distance Vector | Small networks | Hop count |
| **OSPF** | Link State | Enterprise | Cost |
| **BGP** | Path Vector | Internet backbone | AS path |
| **EIGRP** | Hybrid | Cisco networks | Composite |

---

## 🛡️ Routing Security Best Practices

| Practice | Description |
|----------|-------------|
| **Filter routes** | Only accept legitimate routes |
| **Monitor BGP** | Watch for route hijacking |
| **Use RPKI** | Resource Public Key Infrastructure |
| **Encrypt traffic** | VPN for sensitive communications |
| **Log routing changes** | Detect anomalies |
| **Redundant paths** | Multiple routes for reliability |

---

## 📝 Key Takeaways

| Concept | Remember |
|---------|----------|
| Default Gateway | Router connecting to other networks |
| TTL | Prevents packet loops (64 Linux, 128 Windows) |
| Traceroute | Shows path and hop count |
| Routing Table | List of known network paths |
| Attacks | Route hijacking, ICMP redirect, TTL manipulation |
| Security | Filter routes, monitor BGP, use VPN |

---

<div align="center">

**⬅️ Previous:** [HTTP/HTTPS](../05_HTTP_HTTPS/README.md) | **➡️ Next:** [Scripts](../scripts/)

</div>
