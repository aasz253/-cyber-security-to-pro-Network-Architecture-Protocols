# 10 Essential Linux Commands for Cyber Security

## Quick Reference
[All the answers above...]

## Common Pitfalls
1. **Don't use `ifconfig`** - It's deprecated. Use `ip a`
2. **Don't use `netstat`** - Use `ss`
3. **Don't use `777` permissions** - Security risk!
4. **Always use `grep -r` carefully** - Can crash systems
5. **Know the difference** between `/root` and `/`

## Real-World Scenarios
- **Incident Response:** Use `ps`, `netstat`, and `find` to find malware
- **Hardening:** Use `chmod` and `chattr` to secure files
- **Forensics:** Use `grep` and `find` to search logs
