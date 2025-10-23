# top - Display System Tasks

[← Previous: ps](13-ps.md) | [Back to Index](index.md) | [Next: df →](15-df.md)

---

## Overview

`top` provides a real-time, dynamic view of running processes. Shows system summary and process list updated continuously.

## Syntax

```bash
top [OPTIONS]
```

## ⌨️ Interactive Commands (while running)

| Key | Action |
|-----|--------|
| `h` or `?` | Help |
| `q` | Quit |
| `k` | Kill process |
| `r` | Renice process |
| `P` | Sort by CPU |
| `M` | Sort by memory |
| `T` | Sort by time |
| `c` | Show full command |
| `1` | Toggle CPU cores |
| `u` | Filter by user |
| `f` | Field management |
| `Space` | Refresh |

## Common Usage

```bash
# Basic top
top

# Update every 2 seconds
top -d 2

# Show specific user
top -u username

# Batch mode (non-interactive)
top -b -n 1

# Show specific PID
top -p 1234

# Multiple PIDs
top -p 1234 -p 5678

# Save configuration
# Press 'W' while running
```

## 🔥 Useful Oneliners

```bash
# Run for 5 iterations and quit
top -b -n 5

# Monitor specific process
top -p $(pgrep nginx | head -1)

# Output to file
top -b -n 1 > top_snapshot.txt

# CPU-sorted output
top -b -n 1 | head -20

# Memory usage snapshot
top -b -n 1 -o %MEM | head -20

# Monitor user processes
watch -n 5 'top -b -n 1 -u username | head -20'

# Show only active processes
top -b -n 1 -i

# Wide output
top -b -n 1 -w 512

# Show threads
top -H

# Highlight changes
top -d 2  # Then press 'z' for color

# Filter by command
top -b -n 1 | grep python
```

## 🔗 Piping and Logging

```bash
# Log top output every minute
while true; do
    date >> top.log
    top -b -n 1 | head -20 >> top.log
    sleep 60
done

# Extract process list
top -b -n 1 | tail -n +8

# Get load average
top -b -n 1 | grep "load average"

# Monitor and alert
top -b -n 1 | awk '$9 > 90 {print "High CPU:", $12}'

# CSV format (sort of)
top -b -n 1 | tail -n +8 | sed 's/\s\+/,/g'
```

## 💡 Pro Tips

### Understanding the Header

```
top - 10:30:45 up 5 days, 2:15, 3 users, load average: 0.52, 0.48, 0.45
Tasks: 245 total, 2 running, 243 sleeping, 0 stopped, 0 zombie
%Cpu(s): 12.5 us, 3.2 sy, 0.0 ni, 84.1 id, 0.1 wa, 0.0 hi, 0.1 si, 0.0 st
MiB Mem : 15872.2 total, 1234.5 free, 8765.4 used, 5872.3 buff/cache
MiB Swap: 4096.0 total, 4096.0 free, 0.0 used. 6234.8 avail Mem
```

**Explanation:**
- `load average` - 1, 5, 15 minute averages
- `us` - user CPU time
- `sy` - system CPU time
- `id` - idle
- `wa` - I/O wait
- `buff/cache` - cached memory

### Sorting

```bash
# While top is running:
# P - Sort by CPU
# M - Sort by memory
# T - Sort by running time
# N - Sort by PID

# From command line:
top -o %CPU    # Sort by CPU
top -o %MEM    # Sort by memory
top -o TIME+   # Sort by time
```

### Customizing Display

```bash
# Show individual CPU cores
# Press '1' while running

# Show full command paths
# Press 'c' while running

# Toggle highlighting
# Press 'z' for color, 'b' for bold

# Change refresh rate
# Press 'd' then enter seconds

# Filter fields
# Press 'f' to select fields
# Press 'space' to toggle, 'q' to save
```

## ⚠️ Common Issues

### 1. High Load vs High CPU

```bash
# Load average > # of cores = potential issue
# Example: 8-core system with load of 12.0

# Check I/O wait
# If 'wa' is high, likely disk bottleneck
```

### 2. Memory Interpretation

```bash
# Used memory includes cache!
# Check 'avail Mem' for true available memory

# Swap usage:
# Some swap usage is normal
# High swap usage + low free RAM = problem
```

### 3. Batch Mode Output

```bash
# ❌ Interactive keys don't work
top -b

# ✅ Use flags for non-interactive
top -b -n 1 -o %MEM
```

## 🎯 Real-World Examples

### Example 1: Quick System Check

```bash
# Current state snapshot
top -b -n 1 | head -20

# Check if system is busy
top -b -n 1 | grep "load average"

# Who's using CPU
top -b -n 1 -o %CPU | head -15

# Who's using memory
top -b -n 1 -o %MEM | head -15
```

### Example 2: Monitoring Specific Processes

```bash
# Monitor nginx
top -p $(pgrep nginx | tr '\n' ' ' | sed 's/ $//' | tr ' ' ',')

# Monitor user activity
top -u apache

# Monitor with threads
top -H -p 1234

# Monitor multiple processes
top -p $(pgrep 'nginx|php|mysql' | tr '\n' ',' | sed 's/,$//')
```

### Example 3: Logging and Alerting

```bash
# Create hourly snapshots
crontab -e
# Add: 0 * * * * top -b -n 1 > /var/log/top-$(date +\%Y\%m\%d-\%H).txt

# Alert on high load
if [ $(top -b -n 1 | grep "load average" | awk '{print $12}' | cut -d. -f1) -gt 4 ]; then
    echo "High load detected!" | mail -s "Alert" admin@example.com
fi

# Monitor memory pressure
while true; do
    MEM=$(top -b -n 1 | grep "avail Mem" | awk '{print $8}' | cut -d. -f1)
    if [ $MEM -lt 1000 ]; then
        echo "$(date): Low memory: ${MEM}MB" >> /var/log/mem-alert.log
    fi
    sleep 60
done
```

### Example 4: Performance Analysis

```bash
# Collect 60 samples over 1 hour
top -b -d 60 -n 60 > performance-$(date +%Y%m%d).log

# Extract CPU usage trends
top -b -n 60 -d 1 | grep "^%Cpu" > cpu-trend.txt

# Process-specific monitoring
while true; do
    top -b -n 1 -p 1234 | tail -1 >> process-1234.log
    sleep 5
done
```

## 📊 top vs Other Tools

| Feature | top | htop | ps | vmstat |
|---------|-----|------|----|----|
| Interactive | ✅ | ✅ Better | ❌ | ❌ |
| Real-time | ✅ | ✅ | ❌ | ✅ |
| Color | ⚠️ Basic | ✅ Better | ❌ | ❌ |
| Mouse support | ❌ | ✅ | ❌ | ❌ |
| Process tree | ⚠️ | ✅ Better | ✅ | ❌ |
| System stats | ✅ | ✅ Better | ❌ | ✅ Better |

## 🔍 Advanced Usage

### Batch Mode for Scripts

```bash
# Get top 10 CPU processes
top -b -n 1 -o %CPU | tail -n +8 | head -10

# Extract load average
top -b -n 1 | awk '/load average/ {print $12, $13, $14}'

# Get memory usage
top -b -n 1 | awk '/MiB Mem/ {print "Used: " $8 ", Free: " $6}'

# Process count by state
top -b -n 1 | awk '/^Tasks/ {print}'
```

### Custom Display

```bash
# .toprc configuration file
echo "RCfile for \"top with windows\"
Id:i, Mode_altscr=0, ...
" > ~/.toprc

# Minimal display (CPU only)
top -b -n 1 | awk 'NR==1 || NR==3'

# Custom columns
top -b -n 1 -o %CPU | awk 'NR>7 {printf "%-20s %5s %5s\n", $12, $9, $10}' | head -15
```

### Monitoring Scripts

```bash
# Kill process if CPU > 90%
top -b -n 1 | awk '$9 > 90 {system("kill -9 " $1)}'

# Alert if load > threshold
LOAD=$(top -b -n 1 | grep "load average" | awk '{print $10}' | cut -d, -f1)
if (( $(echo "$LOAD > 4.0" | bc -l) )); then
    echo "High load: $LOAD"
fi

# Track specific process
watch -n 5 'top -b -n 1 -p $(pgrep myapp) | tail -1'
```

## 📚 Related Commands

- [htop](14-top.md) - Better interactive process viewer
- [ps](13-ps.md) - Process snapshot
- [vmstat](14-top.md) - Virtual memory stats
- [iostat](14-top.md) - I/O statistics
- [iotop](14-top.md) - I/O by process
- [atop](14-top.md) - Advanced system monitor

## 🎓 Better Alternatives

```bash
# htop - more user-friendly
sudo apt install htop
htop

# glances - beautiful dashboard
pip install glances
glances

# btop - modern resource monitor
btop

# nmon - performance monitor
nmon
```

---

> **Quick Reference Card**
> ```bash
> top                    # Start top
> top -d 2               # Update every 2s
> top -u user            # Filter by user
> top -p PID             # Monitor PID
> top -b -n 1            # Batch mode
> top -H                 # Show threads
>
> # While running:
> P - Sort by CPU
> M - Sort by memory
> k - Kill process
> 1 - Show all CPUs
> q - Quit
> ```

[← Previous: ps](13-ps.md) | [Back to Index](index.md) | [Next: df →](15-df.md)
