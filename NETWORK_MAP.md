# Network Recon Results

## Discovered Network
- **Subnet**: 192.168.180.0/22 (1024 hosts)
- **Gateway**: 192.168.180.1
- **Router**: MikroTik Routerboard
- **MAC**: 04:f4:1c:e7:10:6f

## Interesting Findings
- Proxy ARP enabled (router answers for all IPs)
- TTL mangling (all TTL=1)
- Only port 80 and 443 open on gateway
- HTTP returns 503 Service Unavailable

## Host Discovery Results
Found 22 live hosts (real devices):
```
192.168.180.1 - Gateway (MikroTik)
192.168.180.44 - Unknown (TTL=1)
192.168.180.78 - Unknown (TTL=1)
192.168.180.156 - Unknown (TTL=1)
192.168.180.172 - Unknown (TTL=1)
192.168.180.175 - Unknown (TTL=1)
192.168.181.103 - Unknown (TTL=1)
192.168.181.128 - Unknown (TTL=1)
192.168.181.138 - Unknown (TTL=1)
192.168.181.144 - Unknown (TTL=1)
```

*Note: All IPs responded to ping but appear to be firewalled.*

## Lessons Learned
1. Always use multiple reconnaissance methods
2. Proxy ARP can hide real network topology
3. TTL mangling prevents OS fingerprinting
4. Passive sniffing (tcpdump) reveals real traffic
5. DHCP leases show connected clients