# find - Search for Files

[← Previous: du](16-du.md) | [Back to Index](index.md) | [Next: xargs →](18-xargs.md)

---

## Overview

`find` searches for files and directories in a directory hierarchy based on various criteria and can execute actions on matches.

## Syntax

```bash
find [PATH...] [OPTIONS] [EXPRESSION]
```

## ⌨️ Most Used Options

| Option | Description | Example |
|--------|-------------|---------|
| `-name` | Match by name | `find . -name "*.txt"` |
| `-iname` | Case-insensitive name | `find . -iname "*.TXT"` |
| `-type` | File type (f/d/l) | `find . -type f` |
| `-size` | File size | `find . -size +100M` |
| `-mtime` | Modified time | `find . -mtime -7` |
| `-user` | Owner | `find . -user john` |
| `-perm` | Permissions | `find . -perm 755` |
| `-exec` | Execute command | `find . -name "*.log" -exec rm {} \;` |
| `-delete` | Delete matches | `find . -name "*.tmp" -delete` |

## Common Usage

```bash
# Find by name
find . -name "file.txt"
find . -name "*.jpg"

# Case-insensitive
find . -iname "readme*"

# Find directories only
find . -type d

# Find files only
find . -type f

# Find by size
find . -size +100M  # Larger than 100MB
find . -size -1M    # Smaller than 1MB

# Modified in last 7 days
find . -mtime -7

# Modified more than 30 days ago
find . -mtime +30

# By permissions
find . -perm 777
```

## 🔥 Useful Oneliners

```bash
# Find and delete
find . -name "*.tmp" -delete

# Find and list with details
find . -name "*.log" -ls

# Find empty files
find . -type f -empty

# Find empty directories
find . -type d -empty

# Find by multiple extensions
find . -name "*.jpg" -o -name "*.png"

# Find and count
find . -type f | wc -l

# Find large files (>1GB)
find . -type f -size +1G

# Find recently modified
find . -type f -mtime -1

# Find and copy
find . -name "*.conf" -exec cp {} /backup/ \;

# Find and move
find . -name "*.log" -exec mv {} /archive/ \;

# Find with permissions
find . -type f -perm 644

# Find setuid files (security)
find / -perm -4000 2>/dev/null

# Find by user
find /home -user john

# Find by group
find /var -group www-data

# Find files accessed today
find . -atime 0

# Find files not accessed in 100 days
find . -atime +100

# Find and tar
find . -name "*.doc" -exec tar -rvf docs.tar {} \;

# Find broken symlinks
find . -type l ! -exec test -e {} \; -print

# Find and change permissions
find . -type f -exec chmod 644 {} \;
find . -type d -exec chmod 755 {} \;

# Find files by inode
find . -inum 12345

# Find excluding directory
find . -path ./node_modules -prune -o -name "*.js" -print

# Find files with spaces in names
find . -name "* *"

# Find world-writable files
find . -perm -002

# Find files modified in last hour
find . -type f -mmin -60

# Find duplicate filenames
find . -type f -printf "%f\n" | sort | uniq -d
```

## 🔗 Piping Examples

```bash
# Count files by extension
find . -type f | sed 's/.*\.//' | sort | uniq -c | sort -rn

# Find and grep
find . -name "*.txt" -exec grep "pattern" {} +

# Find and zip
find . -name "*.log" | xargs gzip

# Total size of found files
find . -name "*.jpg" -exec du -ch {} + | grep total$

# Find and list sorted by size
find . -type f -exec ls -lh {} \; | sort -k5 -h

# Recent files with details
find . -type f -mtime -1 -ls | sort -k11
```

## 💡 Pro Tips

### Time-based Searches

```bash
# Modified
-mtime n   # Exactly n days ago
-mtime -n  # Less than n days ago
-mtime +n  # More than n days ago

# Examples
find . -mtime 0     # Modified today
find . -mtime -7    # Last 7 days
find . -mtime +30   # Older than 30 days

# Minutes instead of days
find . -mmin -60    # Last hour
find . -mmin +120   # More than 2 hours ago

# Access time
find . -atime -7    # Accessed in last 7 days

# Changed (inode change)
find . -ctime -7    # Changed in last 7 days
```

### Size Units

```bash
-size n[bckMG]
# b: 512-byte blocks (default)
# c: bytes
# k: kilobytes
# M: megabytes
# G: gigabytes

# Examples
find . -size 1M      # Exactly 1MB
find . -size +100M   # Larger than 100MB
find . -size -1k     # Smaller than 1KB
find . -size +1G     # Larger than 1GB
```

### Exec vs Xargs

```bash
# -exec: runs command for each file (slower)
find . -name "*.txt" -exec echo {} \;

# -exec with +: batch mode (faster)
find . -name "*.txt" -exec echo {} +

# xargs: even faster, more flexible
find . -name "*.txt" | xargs echo

# Parallel execution
find . -name "*.jpg" | xargs -P 4 -n 1 convert {} {}.png
```

## ⚠️ Common Pitfalls

### 1. exec Syntax

```bash
# ❌ Missing \;
find . -name "*.txt" -exec rm {}

# ✅ Correct
find . -name "*.txt" -exec rm {} \;
find . -name "*.txt" -exec rm {} +

# {} is placeholder for filename
# \; terminates command (one execution per file)
# + batches files (fewer executions)
```

### 2. Path Pruning

```bash
# ❌ Wrong: still searches node_modules
find . -name "*.js" | grep -v node_modules

# ✅ Correct: skips node_modules entirely
find . -path ./node_modules -prune -o -name "*.js" -print
```

### 3. OR Logic

```bash
# ❌ Won't work as expected
find . -name "*.jpg" -o -name "*.png"

# ✅ Correct: group with parentheses
find . \( -name "*.jpg" -o -name "*.png" \)
```

## 🎯 Real-World Examples

### Example 1: Cleanup Tasks

```bash
# Delete old log files
find /var/log -name "*.log" -mtime +30 -delete

# Delete empty directories
find . -type d -empty -delete

# Clean cache older than 7 days
find ~/.cache -type f -atime +7 -delete

# Remove temp files
find /tmp -name "*.tmp" -mtime +1 -delete

# Archive old files
find /data -name "*.dat" -mtime +90 -exec gzip {} \;
```

### Example 2: Security Audits

```bash
# Find setuid files
find / -perm -4000 -ls 2>/dev/null

# Find world-writable files
find / -perm -002 -type f 2>/dev/null

# Find files without owner
find / -nouser -o -nogroup 2>/dev/null

# Find suspicious permission files
find /home -perm 777 -type f

# Check for unauthorized SSH keys
find /home -name "authorized_keys" -exec ls -la {} \;
```

### Example 3: Development

```bash
# Find all Python files except venv
find . -path ./venv -prune -o -name "*.py" -print

# Find TODO comments
find . -name "*.js" -exec grep -H "TODO" {} \;

# Find large commits (git)
find .git/objects -type f -size +1M

# Count lines of code
find . -name "*.js" -not -path "*/node_modules/*" -exec wc -l {} + | tail -1

# Find modified source files today
find src/ -name "*.cpp" -mtime 0
```

### Example 4: Backup and Migration

```bash
# Backup modified files
find . -mtime -1 -type f -exec cp --parents {} /backup/ \;

# Find and tar by date
find . -type f -newermt "2024-01-01" -print0 | tar -czvf backup.tar.gz --null -T -

# Copy structure (directories only)
find . -type d -exec mkdir -p /dest/{} \;

# Sync modified files
find . -mtime -7 -type f -exec rsync -R {} /dest/ \;
```

## 📊 find vs Other Tools

| Tool | Use Case | Speed | Features |
|------|----------|-------|----------|
| find | Complex searches | Medium | Most powerful |
| locate | Name search | ⚡ Fast | Database-based |
| fd | Modern find | ⚡ Fast | Simpler syntax |
| grep -r | Content search | Slow | Text only |

## 🔍 Advanced Usage

### Complex Logic

```bash
# AND (default)
find . -name "*.txt" -size +1M

# OR
find . -name "*.txt" -o -name "*.pdf"

# NOT
find . ! -name "*.txt"
find . -not -name "*.txt"

# Combined
find . \( -name "*.txt" -o -name "*.pdf" \) -size +1M

# Exclude multiple
find . ! -name "*.git*" ! -name "node_modules"
```

### Printf Format

```bash
# Custom output format
find . -type f -printf "%p %s bytes\n"

# With timestamps
find . -type f -printf "%TY-%Tm-%Td %p\n"

# Detailed format
find . -printf "%M %u %g %s %p\n"

# CSV format
find . -type f -printf "%p,%s,%TY-%Tm-%Td\n"
```

### Depth Control

```bash
# Only current directory
find . -maxdepth 1 -name "*.txt"

# Skip deep nesting
find . -maxdepth 3 -name "*.conf"

# From specific depth
find . -mindepth 2 -name "*.log"

# Exact depth
find . -mindepth 2 -maxdepth 2 -type d
```

## 📚 Related Commands

- [locate](17-find.md) - Fast name search
- [grep](05-grep.md) - Search file contents
- [xargs](18-xargs.md) - Build commands
- [fd](17-find.md) - Modern find alternative
- [fzf](17-find.md) - Fuzzy finder

## 🎓 Modern Alternatives

```bash
# fd - faster, simpler
fd "*.txt"
fd -e jpg -e png

# fzf - interactive
find . | fzf

# ripgrep - for content
rg "pattern" -g "*.txt"
```

---

> **Quick Reference Card**
> ```bash
> find . -name "*.txt"           # Find by name
> find . -type f                 # Files only
> find . -size +100M             # Large files
> find . -mtime -7               # Modified last week
> find . -name "*.log" -delete   # Find and delete
> find . -name "*.txt" -exec cat {} \;  # Execute command
> find . -path ./dir -prune -o -print   # Exclude directory
> ```

[← Previous: du](16-du.md) | [Back to Index](index.md) | [Next: xargs →](18-xargs.md)
