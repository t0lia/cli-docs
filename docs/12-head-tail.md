# head & tail - Output File Parts

[← Previous: uniq](11-uniq.md) | [Back to Index](index.md) | [Next: ps →](13-ps.md)

---

## Overview

`head` displays the beginning of files, while `tail` displays the end. Both are essential for viewing large files without loading the entire content.

## Syntax

```bash
head [OPTIONS] [FILE...]
tail [OPTIONS] [FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | head | tail |
|------|-------------|------|------|
| `-n NUM` | Number of lines | ✅ | ✅ |
| `-c NUM` | Number of bytes | ✅ | ✅ |
| `-q` | Quiet (no headers) | ✅ | ✅ |
| `-v` | Verbose (with headers) | ✅ | ✅ |
| `-f` | Follow file (live updates) | ❌ | ✅ |
| `-F` | Follow with retry | ❌ | ✅ |
| `--pid=PID` | Stop when PID dies | ❌ | ✅ |

## Common Usage - head

```bash
# First 10 lines (default)
head file.txt

# First N lines
head -n 20 file.txt
head -20 file.txt  # Short form

# First N bytes
head -c 100 file.txt

# Multiple files
head file1.txt file2.txt

# All except last N lines
head -n -10 file.txt  # All except last 10
```

## Common Usage - tail

```bash
# Last 10 lines (default)
tail file.txt

# Last N lines
tail -n 20 file.txt
tail -20 file.txt  # Short form

# Last N bytes
tail -c 100 file.txt

# Skip first N lines
tail -n +10 file.txt  # From line 10 to end

# Follow file (live updates)
tail -f file.log

# Follow with retries (if file rotated)
tail -F file.log

# Follow until process dies
tail -f file.log --pid=1234
```

## 🔥 Useful Oneliners

### head Examples

```bash
# First line only
head -n 1 file.txt

# Preview files
head -n 5 *.txt

# First 100 characters
head -c 100 file.txt

# All but last 100 lines
head -n -100 file.txt

# Quick file sample
head -n 1000 large.log > sample.log

# Extract CSV header
head -n 1 data.csv

# Top processes by CPU
ps aux | head -n 11

# First 10 files
ls | head -n 10

# Quick preview of multiple logs
head -n 20 /var/log/*.log
```

### tail Examples

```bash
# Last line only
tail -n 1 file.txt

# Skip header (from line 2)
tail -n +2 data.csv

# Watch log file
tail -f /var/log/syslog

# Follow multiple files
tail -f file1.log file2.log

# Last 100 characters
tail -c 100 file.txt

# Show last 50 lines and follow
tail -n 50 -f app.log

# Follow compressed log
zcat app.log.gz | tail -f

# Watch until process ends
tail -f app.log --pid=$(pgrep myapp)

# Bottom 10 processes by memory
ps aux | sort -k4 -rn | tail -n +2 | head -n 10

# Latest modified files
ls -lt | tail -n +2 | head -n 10

# Skip first 100 lines
tail -n +101 large.txt
```

## 🔗 Piping Examples

```bash
# First 10 lines of sorted output
sort file.txt | head -n 10

# Last 10 errors
grep ERROR app.log | tail -n 10

# Skip CSV header, process data
tail -n +2 data.csv | cut -d',' -f1,3

# Top 10 largest files
du -ah | sort -rh | head -n 10

# Recent commands
history | tail -n 20

# Monitor multiple logs
tail -f *.log | grep ERROR

# Paginate long output
command | head -n 50 | less

# Sample middle of file
head -n 1000 file.txt | tail -n 100

# Real-time filtered logs
tail -f app.log | grep --line-buffered ERROR
```

## 💡 Pro Tips

### Negative Values

```bash
# head with negative: exclude from end
head -n -10 file.txt  # All except last 10 lines

# tail with positive: skip from start
tail -n +10 file.txt  # From line 10 to end

# Useful combination: extract middle section
head -n 100 file.txt | tail -n 20  # Lines 81-100
```

### Following Logs

```bash
# Basic follow
tail -f app.log

# Follow with grep
tail -f app.log | grep --line-buffered ERROR

# Follow multiple files
tail -f file1.log file2.log

# Follow rotated logs (-F retries on rotation)
tail -F /var/log/app.log

# Follow until process dies
tail -f app.log --pid=$(pgrep myapp)

# Follow with timestamps
tail -f app.log | while read line; do echo "$(date): $line"; done

# Colored follow
tail -f app.log | grep --color=always -E 'ERROR|WARNING|$'
```

### Performance with Large Files

```bash
# Fast: head is very efficient
head -n 100 huge_file.txt

# Slower: tail must scan file
tail -n 100 huge_file.txt

# Much slower: middle extraction
sed -n '1000000,1000100p' huge_file.txt

# Fast alternative for middle:
awk 'NR>=1000000 && NR<=1000100' huge_file.txt
```

## ⚠️ Common Pitfalls

### 1. Sign Confusion

```bash
# Different meanings:
head -n 10 file    # First 10 lines
head -n -10 file   # All except last 10

tail -n 10 file    # Last 10 lines
tail -n +10 file   # From line 10 to end
```

### 2. tail -f on Rotated Logs

```bash
# ❌ Stops following after rotation
tail -f app.log

# ✅ Keeps following new file
tail -F app.log
```

### 3. Binary Files

```bash
# ❌ Corrupts terminal
head binary_file

# ✅ Use hexdump
hexdump -C binary_file | head

# ✅ Or strings
strings binary_file | head
```

## 🎯 Real-World Examples

### Example 1: Log Monitoring

```bash
# Watch error log
tail -f /var/log/apache2/error.log

# Follow and filter
tail -f app.log | grep --line-buffered 'ERROR\|CRITICAL'

# Monitor multiple services
tail -f /var/log/{nginx,mysql,php}/*.log

# Follow with highlighting
tail -f app.log | grep --color -E 'ERROR|WARNING|$'

# Rate of errors per minute
tail -f app.log | grep --line-buffered ERROR | while read; do echo "$(date +%T)"; done | uniq -c
```

### Example 2: Data Processing

```bash
# Skip CSV header
tail -n +2 data.csv | wc -l

# Process last 1000 records
tail -n 1000 data.csv | process.sh

# Extract sample from large file
head -n 10000 large.csv > sample.csv

# Get middle section
tail -n +1000 file.txt | head -n 100  # Lines 1000-1099
```

### Example 3: System Monitoring

```bash
# Recent logins
last | head -n 20

# Latest syslog entries
tail /var/log/syslog

# Watch for SSH attempts
tail -f /var/log/auth.log | grep sshd

# Monitor disk usage changes
watch -n 60 'df -h | tail -n +2'

# Track process count
watch -n 5 'ps aux | wc -l | tail -n 1'
```

### Example 4: File Analysis

```bash
# First and last lines
echo "First:"; head -n 1 file.txt; echo "Last:"; tail -n 1 file.txt

# Check file format
head -n 5 unknown_file.txt

# Compare beginnings
head -n 20 file1.txt file2.txt

# Sample for testing
head -n 1000 production.csv > test.csv

# Show line range
sed -n '100,200p' file.txt
# Or with head/tail:
head -n 200 file.txt | tail -n 100
```

## 📊 Comparison with Other Tools

| Task | Command | Speed |
|------|---------|-------|
| First N lines | `head -n N` | ⚡ Fast |
| Last N lines | `tail -n N` | ⚡ Fast |
| Specific line | `sed -n 'Np'` | ⚠️ Slower |
| Line range | `sed -n 'N,Mp'` | ⚠️ Slower |
| Follow file | `tail -f` | ⚡ Efficient |
| Random lines | `shuf -n N` | ⚠️ Slower |

## 🔍 Advanced Usage

### Combining head and tail

```bash
# Extract middle section
head -n 100 file | tail -n 20  # Lines 81-100

# All except first and last 10
tail -n +11 file | head -n -10

# Every 10th line
awk 'NR % 10 == 0' file  # Better than head/tail

# Random sample
shuf file | head -n 100
```

### Multiple Files

```bash
# Show all with headers
head -v file1 file2 file3

# Show all without headers
head -q file1 file2 file3

# First line of each file
head -n 1 -q *.txt

# Last line of each file
tail -n 1 -q *.log
```

### Byte Mode

```bash
# First 1 KB
head -c 1024 file.bin

# Last 1 KB
tail -c 1024 file.bin

# Skip first 1 KB
tail -c +1025 file.bin

# All except last 1 KB
head -c -1024 file.bin

# Useful for binary files
head -c 100 image.png | xxd
```

## 📚 Related Commands

- [less](12-head-tail.md) - Page through files
- [more](12-head-tail.md) - Simple pager
- [sed](06-sed.md) - Extract specific lines
- [awk](07-awk.md) - Line range extraction
- [cat](04-cat.md) - Display entire files

## 🎓 Modern Alternatives

```bash
# bat (better cat with paging)
bat file.txt

# lnav (log navigator)
lnav /var/log/*.log

# multitail (multiple tail -f)
multitail file1.log file2.log

# ccze (colorize logs)
tail -f /var/log/syslog | ccze
```

---

> **Quick Reference Card**
> ```bash
> head file                    # First 10 lines
> head -n 20 file              # First 20 lines
> head -c 100 file             # First 100 bytes
> head -n -10 file             # All except last 10
> tail file                    # Last 10 lines
> tail -n 20 file              # Last 20 lines
> tail -n +10 file             # From line 10 to end
> tail -f file                 # Follow file
> tail -F file                 # Follow with retry
> head file | tail -n 5        # Lines 6-10
> ```

[← Previous: uniq](11-uniq.md) | [Back to Index](index.md) | [Next: ps →](13-ps.md)
