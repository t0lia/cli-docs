# ssh - Secure Shell

[← Previous: jq](19-jq.md) | [Back to Index](index.md)

---

## Overview

`ssh` (Secure Shell) is a cryptographic network protocol for secure remote login and command execution. It's the standard tool for managing remote Linux servers.

## Syntax

```bash
ssh [OPTIONS] [user@]hostname [command]
```

## ⌨️ Most Used Options

| Option | Description | Example |
|--------|-------------|---------|
| `-p PORT` | Specify port | `ssh -p 2222 user@host` |
| `-i KEY` | Identity file (private key) | `ssh -i ~/.ssh/mykey user@host` |
| `-L` | Local port forwarding | `ssh -L 8080:localhost:80 user@host` |
| `-R` | Remote port forwarding | `ssh -R 9090:localhost:3000 user@host` |
| `-D` | Dynamic port forwarding (SOCKS) | `ssh -D 1080 user@host` |
| `-N` | No remote command (forwarding only) | `ssh -N -L 8080:localhost:80 user@host` |
| `-f` | Background mode | `ssh -f -N -L 8080:localhost:80 user@host` |
| `-v` | Verbose (debugging) | `ssh -v user@host` |
| `-C` | Compression | `ssh -C user@host` |
| `-X` | X11 forwarding | `ssh -X user@host` |

## Common Usage

```bash
# Basic connection
ssh user@hostname

# With specific port
ssh -p 2222 user@hostname

# With private key
ssh -i ~/.ssh/mykey user@hostname

# Execute remote command
ssh user@hostname "ls -la"

# Interactive with command
ssh user@hostname -t "cd /var/log && bash"

# Local port forwarding
ssh -L 3306:localhost:3306 user@hostname

# Copy files (alternative to scp)
ssh user@host "cat /remote/file" > local_file
```

## 🔥 Useful Oneliners

```bash
# Execute command and exit
ssh user@host "uptime"

# Remote script execution
ssh user@host "bash -s" < local_script.sh

# Execute with sudo
ssh user@host "sudo systemctl restart nginx"

# Pipe through SSH
cat file.txt | ssh user@host "cat > /remote/path/file.txt"

# Compress and transfer
tar czf - /local/dir | ssh user@host "tar xzf - -C /remote/dir"

# Remote backup
ssh user@host "tar czf - /data" > backup.tar.gz

# Port forwarding in background
ssh -f -N -L 8080:localhost:80 user@host

# SOCKS proxy
ssh -D 1080 -f -N user@host

# X11 forwarding
ssh -X user@host xclock

# Keep connection alive
ssh -o ServerAliveInterval=60 user@host

# Jump host (proxy)
ssh -J jumphost user@target

# Multiple jump hosts
ssh -J jump1,jump2 user@target

# SSH tunnel
ssh -L 9000:localhost:5432 user@database-server

# Reverse tunnel
ssh -R 8080:localhost:80 user@remote

# Execute local script on remote
ssh user@host < local_script.sh

# Interactive shell with specific command first
ssh user@host -t "cd /app && bash"

# Copy SSH key
ssh-copy-id user@host

# Generate SSH key
ssh-keygen -t ed25519 -C "user@email.com"

# Test SSH connection
ssh -T git@github.com

# SSH with password (not recommended)
sshpass -p 'password' ssh user@host

# SSH config test
ssh -F ~/.ssh/config -T user@host

# Force password authentication
ssh -o PreferredAuthentications=password user@host

# Disable strict host checking (testing only!)
ssh -o StrictHostKeyChecking=no user@host

# Debug connection
ssh -vvv user@host
```

## 🔗 Piping and Combinations

```bash
# Execute and process locally
ssh user@host "cat /var/log/app.log" | grep ERROR

# Remote to remote copy
ssh source "cat file" | ssh dest "cat > file"

# Backup with progress
ssh user@host "tar czf - /data" | pv > backup.tar.gz

# Parallel commands
parallel ssh user@host{} "uptime" ::: 1 2 3

# Loop through servers
for server in web{1..3}; do
    ssh user@$server "df -h | grep /$"
done

# Aggregate results
for server in $(cat servers.txt); do
    echo "=== $server ==="
    ssh $server "uptime"
done
```

## 💡 Pro Tips

### SSH Config File (~/.ssh/config)

```bash
# Create config file
cat > ~/.ssh/config << 'EOF'
# Default settings
Host *
    ServerAliveInterval 60
    ServerAliveCountMax 3

# Production server
Host prod
    HostName prod.example.com
    User admin
    Port 2222
    IdentityFile ~/.ssh/prod_key

# Development server
Host dev
    HostName 192.168.1.100
    User developer
    ForwardAgent yes

# Jump host configuration
Host target
    HostName target.internal
    ProxyJump jumphost
    User admin
EOF

# Set permissions
chmod 600 ~/.ssh/config

# Usage
ssh prod  # Instead of ssh -p 2222 -i ~/.ssh/prod_key admin@prod.example.com
```

### SSH Keys

```bash
# Generate key pair (Ed25519 - recommended)
ssh-keygen -t ed25519 -C "your_email@example.com"

# Generate RSA key (older systems)
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

# Copy public key to server
ssh-copy-id user@host

# Manual key copy
cat ~/.ssh/id_ed25519.pub | ssh user@host "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"

# List key fingerprints
ssh-keygen -l -f ~/.ssh/id_ed25519.pub

# Change key passphrase
ssh-keygen -p -f ~/.ssh/id_ed25519

# Test key authentication
ssh -i ~/.ssh/id_ed25519 -o PreferredAuthentications=publickey user@host
```

### Port Forwarding

```bash
# Local port forwarding (access remote service locally)
# Local:8080 -> Remote:80
ssh -L 8080:localhost:80 user@remote
# Access: http://localhost:8080

# Forward to different host through remote
ssh -L 3306:database.internal:3306 user@jumphost
# Access: mysql -h 127.0.0.1 -P 3306

# Remote port forwarding (expose local service remotely)
ssh -R 9090:localhost:3000 user@remote
# Remote users can access your local:3000 via remote:9090

# Dynamic port forwarding (SOCKS proxy)
ssh -D 1080 user@remote
# Configure browser to use SOCKS5 proxy localhost:1080

# Background tunnel
ssh -f -N -L 8080:localhost:80 user@remote
```

## ⚠️ Common Pitfalls

### 1. Permission Issues

```bash
# ❌ Too open permissions
chmod 777 ~/.ssh
# Error: "Bad owner or permissions"

# ✅ Correct permissions
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_*
chmod 644 ~/.ssh/id_*.pub
chmod 600 ~/.ssh/config
chmod 600 ~/.ssh/authorized_keys
```

### 2. Host Key Verification

```bash
# First connection
ssh user@host
# Warning: The authenticity of host can't be established...

# Accept: Type 'yes'

# Changed host key (potential MITM attack!)
# Remove old key
ssh-keygen -R hostname

# Or edit ~/.ssh/known_hosts manually
```

### 3. Connection Timeouts

```bash
# ❌ Connection drops after idle time
ssh user@host
# (idle for a while) -> Connection closed

# ✅ Keep alive
ssh -o ServerAliveInterval=60 -o ServerAliveCountMax=3 user@host

# ✅ Or in ~/.ssh/config
Host *
    ServerAliveInterval 60
```

## 🎯 Real-World Examples

### Example 1: Server Management

```bash
# Check server status
ssh prod "uptime && free -h && df -h"

# Restart service
ssh prod "sudo systemctl restart nginx && sudo systemctl status nginx"

# Deploy application
tar czf - app/ | ssh prod "tar xzf - -C /var/www/"

# Run maintenance
ssh prod << 'EOF'
sudo apt update
sudo apt upgrade -y
sudo systemctl restart apache2
sudo systemctl status apache2
EOF

# Monitor logs
ssh prod "tail -f /var/log/app.log | grep ERROR"
```

### Example 2: Database Access

```bash
# SSH tunnel to database
ssh -L 3306:localhost:3306 db-server &
mysql -h 127.0.0.1 -P 3306 -u user -p

# Remote database backup
ssh db-server "mysqldump -u root -p mydb" | gzip > backup.sql.gz

# Restore database
gunzip < backup.sql.gz | ssh db-server "mysql -u root -p mydb"

# MongoDB tunnel
ssh -L 27017:localhost:27017 mongo-server
mongo --host localhost --port 27017
```

### Example 3: File Operations

```bash
# Quick file copy
ssh server "cat /remote/file" > local_file

# Sync directories
rsync -avz -e ssh /local/dir user@server:/remote/dir

# Archive and transfer
tar czf - /dir | ssh server "cat > backup.tar.gz"

# Transfer with progress
tar czf - /dir | pv | ssh server "cat > backup.tar.gz"

# Remote extraction
cat archive.tar.gz | ssh server "tar xzf - -C /dest"
```

### Example 4: Development Workflows

```bash
# Test on remote server
ssh dev "cd /app && npm test"

# Watch remote logs
ssh dev "tail -f /var/log/app.log" | grep --color ERROR

# Remote development
ssh -R 3000:localhost:3000 dev
# Now remote server can access your local:3000

# Git operations
ssh git@github.com -T
ssh-keygen -t ed25519 -C "git@email.com"
ssh-add ~/.ssh/id_ed25519

# Deploy code
git archive --format=tar HEAD | ssh server "tar xf - -C /var/www/app"
```

### Example 5: Security & Monitoring

```bash
# Check SSH connections
ssh server "who"
ssh server "last -n 20"

# Monitor SSH attempts
ssh server "sudo tail -f /var/log/auth.log | grep sshd"

# Security audit
ssh server "sudo grep 'Failed password' /var/log/auth.log | grep -Eo '[0-9.]+' | sort | uniq -c | sort -rn"

# Lock account
ssh server "sudo passwd -l username"

# Change SSH port (remote)
ssh server "sudo sed -i 's/#Port 22/Port 2222/' /etc/ssh/sshd_config && sudo systemctl restart sshd"
```

## 📊 SSH vs Alternatives

| Tool | Use Case | Security | Speed | Features |
|------|----------|----------|-------|----------|
| ssh | Remote shell | ✅ Encrypted | ⚡ Fast | Full |
| telnet | Testing (unencrypted) | ❌ No | ⚡ Fast | Basic |
| rsh | Legacy (insecure) | ❌ No | ⚡ Fast | Basic |
| mosh | Mobile/unstable connection | ✅ | ⚡ Fast | Roaming |

## 🔍 Advanced Usage

### Agent Forwarding

```bash
# Start SSH agent
eval $(ssh-agent)

# Add key
ssh-add ~/.ssh/id_ed25519

# Connect with agent forwarding
ssh -A user@jumphost
# Now from jumphost, you can SSH to other servers without keys

# In config
Host jumphost
    ForwardAgent yes
```

### ProxyJump (Jump Hosts)

```bash
# Single jump
ssh -J jumphost user@target

# Multiple jumps
ssh -J jump1,jump2,jump3 user@target

# In config
Host target
    ProxyJump jumphost
    User admin

# Now just: ssh target
```

### Multiplexing

```bash
# Master connection
ssh -M -S /tmp/ssh-socket user@host

# Reuse connection (instant, no auth)
ssh -S /tmp/ssh-socket user@host

# In config
Host *
    ControlMaster auto
    ControlPath ~/.ssh/control-%r@%h:%p
    ControlPersist 10m

# Now second connection is instant
```

### Escape Sequences

```bash
# While connected, press Enter then ~
~.  # Terminate connection
~^Z # Suspend connection
~#  # List forwarded connections
~?  # Help
~C  # Open command line
```

## 📚 Related Commands

- [scp](20-ssh.md) - Secure copy
- [sftp](20-ssh.md) - Secure FTP
- [rsync](20-ssh.md) - Remote sync
- [ssh-keygen](20-ssh.md) - Key generation
- [ssh-copy-id](20-ssh.md) - Copy keys
- [ssh-agent](20-ssh.md) - Key agent

## 🎓 Best Practices

```bash
# 1. Use SSH keys, not passwords
ssh-keygen -t ed25519
ssh-copy-id user@host

# 2. Use SSH config
cat >> ~/.ssh/config << EOF
Host myserver
    HostName example.com
    User admin
    IdentityFile ~/.ssh/mykey
EOF

# 3. Disable password authentication (server-side)
# /etc/ssh/sshd_config:
# PasswordAuthentication no

# 4. Use fail2ban to prevent brute force

# 5. Change default port
# Port 2222

# 6. Enable two-factor authentication
# Google Authenticator PAM module

# 7. Regular security audits
ssh server "sudo lastb | head"  # Failed logins
ssh server "sudo last | head"   # Successful logins
```

---

> **Quick Reference Card**
> ```bash
> ssh user@host                     # Connect
> ssh -p 2222 user@host             # Custom port
> ssh -i key user@host              # With key
> ssh user@host "command"           # Execute command
> ssh -L 8080:localhost:80 user@host # Port forward
> ssh -D 1080 user@host             # SOCKS proxy
> ssh-keygen -t ed25519             # Generate key
> ssh-copy-id user@host             # Copy key
> ssh -J jump user@target           # Jump host
> ssh -v user@host                  # Debug
> ```

**Security Reminder**:
- Never share private keys
- Use passphrases for keys
- Regularly rotate keys
- Monitor SSH logs
- Keep SSH client/server updated

[← Previous: jq](19-jq.md) | [Back to Index](index.md)
