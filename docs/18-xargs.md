# xargs - Build and Execute Commands

[← Previous: find](17-find.md) | [Back to Index](index.md) | [Next: jq →](19-jq.md)

---

## Overview

`xargs` builds and executes commands from standard input, enabling powerful command chaining and parallel processing.

## Syntax

```bash
xargs [OPTIONS] [COMMAND [INITIAL-ARGS]]
```

## ⌨️ Most Used Options

| Option | Description | Example |
|--------|-------------|---------|
| `-n NUM` | Max args per command | `xargs -n 1` |
| `-I {}` | Replace string | `xargs -I {} echo {}` |
| `-P NUM` | Parallel execution | `xargs -P 4` |
| `-t` | Print command before executing | `xargs -t` |
| `-p` | Prompt before executing | `xargs -p` |
| `-0` | Null delimiter (for filenames with spaces) | `find -print0 \| xargs -0` |
| `-d DELIM` | Custom delimiter | `xargs -d '\n'` |
| `-r` | Don't run if input empty | `xargs -r` |

## Common Usage

```bash
# Basic usage
echo "file1 file2 file3" | xargs rm

# With custom args per command
echo "1 2 3 4 5" | xargs -n 2 echo

# Replace string
echo "file1 file2" | xargs -I {} echo "Processing {}"

# From file list
cat files.txt | xargs rm

# With find
find . -name "*.txt" | xargs grep "pattern"

# Parallel execution
cat urls.txt | xargs -P 4 -n 1 curl -O
```

## 🔥 Useful Oneliners

```bash
# Delete files from list
cat delete_list.txt | xargs rm

# Create multiple directories
echo "dir1 dir2 dir3" | xargs mkdir

# Download multiple URLs
cat urls.txt | xargs -n 1 wget

# Parallel downloads
cat urls.txt | xargs -P 4 -n 1 curl -O

# Search in multiple files
find . -name "*.log" | xargs grep "ERROR"

# Count lines in all files
find . -name "*.txt" | xargs wc -l

# Change permissions in parallel
find . -name "*.sh" | xargs -P 4 chmod +x

# Rename files
ls *.txt | xargs -I {} mv {} {}.bak

# Compress files
ls *.log | xargs -P 4 -I {} gzip {}

# Print command before running
echo "file1 file2" | xargs -t rm

# Prompt before each command
echo "file1 file2" | xargs -p rm

# Handle spaces in filenames
find . -name "*.txt" -print0 | xargs -0 rm

# Copy files
cat files.txt | xargs -I {} cp {} /backup/

# Run command on each line
cat servers.txt | xargs -I {} ssh {} "uptime"

# Parallel processing
seq 1 10 | xargs -P 4 -I {} bash -c "echo Processing {}; sleep 1"

# Build tar archive
find . -name "*.conf" | xargs tar -czf configs.tar.gz

# Kill processes by name
ps aux | grep myapp | awk '{print $2}' | xargs kill

# Create files
echo "file{1..5}.txt" | xargs touch

# Batch processing
ls *.jpg | xargs -n 5 echo "Batch:"

# Replace extension
ls *.txt | xargs -I {} bash -c 'mv {} "${0/.txt/.md}"' {}
```

## 🔗 Piping Examples

```bash
# Chain with find
find . -type f -name "*.log" | xargs grep "ERROR" | less

# Multiple commands
cat files.txt | xargs -I {} sh -c 'echo {}; cat {}; echo'

# Complex pipeline
ps aux | grep python | awk '{print $2}' | xargs -r kill -9

# With sed
find . -name "*.txt" | xargs sed -i 's/old/new/g'

# Counting
find . -name "*.js" | xargs wc -l | sort -rn

# Backup
find . -mtime -1 | xargs -I {} cp {} /backup/
```

## 💡 Pro Tips

### Parallel Processing

```bash
# Serial (default)
cat jobs.txt | xargs -n 1 ./process.sh

# 4 parallel processes
cat jobs.txt | xargs -P 4 -n 1 ./process.sh

# Max parallel (# of CPU cores)
cat jobs.txt | xargs -P 0 -n 1 ./process.sh

# Parallel with progress
seq 1 100 | xargs -P 4 -I {} bash -c 'echo "Processing {}"; sleep 1'
```

### Replace String

```bash
# Simple replacement
echo "a b c" | xargs -I {} echo "Item: {}"

# Multiple occurrences
echo "file.txt" | xargs -I {} sh -c 'cp {} {}.bak'

# Custom placeholder
echo "test" | xargs -I XX sh -c 'echo "Before XX and after XX"'

# In complex commands
cat files.txt | xargs -I {} bash -c 'if [ -f {} ]; then echo {} exists; fi'
```

### Handling Special Characters

```bash
# Spaces in filenames (use -0 with find -print0)
find . -name "*.txt" -print0 | xargs -0 ls -l

# Custom delimiter
echo "a:b:c" | xargs -d ':' -n 1 echo

# From file with null delimiter
cat files.txt | tr '\n' '\0' | xargs -0 process
```

## ⚠️ Common Pitfalls

### 1. Spaces in Filenames

```bash
# ❌ Fails with spaces
find . -name "*.txt" | xargs rm

# ✅ Use -print0 and -0
find . -name "*.txt" -print0 | xargs -0 rm

# ✅ Alternative: use find -exec
find . -name "*.txt" -exec rm {} +
```

### 2. Empty Input

```bash
# ❌ Runs command even with no input
echo "" | xargs rm -rf /  # DANGEROUS!

# ✅ Use -r to prevent
echo "" | xargs -r rm

# Even better: combine with -n
cat files.txt | xargs -r -n 1 rm
```

### 3. Shell Interpretation

```bash
# ❌ Shell expansion issues
echo "*.txt" | xargs rm  # rm gets literal "*.txt"

# ✅ Use shell explicitly
echo "*.txt" | xargs -I {} bash -c "rm {}"

# ✅ Or expand first
ls *.txt | xargs rm
```

## 🎯 Real-World Examples

### Example 1: Batch File Operations

```bash
# Batch convert images
ls *.jpg | xargs -P 4 -I {} convert {} -resize 50% small-{}

# Batch rename
ls *.jpeg | xargs -I {} bash -c 'mv {} "${0/.jpeg/.jpg}"' {}

# Batch compress
find . -name "*.log" -mtime +30 | xargs -P 4 gzip

# Mass deletion with confirmation
find . -name "*.tmp" | xargs -p rm
```

### Example 2: System Administration

```bash
# Kill multiple processes
pgrep nginx | xargs kill

# Stop services
cat services.txt | xargs -I {} systemctl stop {}

# Update packages
cat packages.txt | xargs apt-get install -y

# Set permissions
find /var/www -type f | xargs chmod 644
find /var/www -type d | xargs chmod 755

# Clean old files
find /tmp -mtime +7 | xargs -r rm -rf
```

### Example 3: Development Workflows

```bash
# Search in source files
find src/ -name "*.js" | xargs grep -n "TODO"

# Run tests in parallel
find tests/ -name "*_test.py" | xargs -P 4 -n 1 python

# Build multiple projects
ls -d project*/ | xargs -I {} bash -c 'cd {} && make'

# Lint files
git ls-files | grep '\.js$' | xargs eslint

# Format code
find . -name "*.go" | xargs -P 4 gofmt -w
```

### Example 4: Data Processing

```bash
# Process log files
cat log_files.txt | xargs -P 4 -I {} bash -c 'gzip {} && mv {}.gz /archive/'

# Extract data
find . -name "*.csv" | xargs -I {} bash -c 'echo {}; head -5 {}'

# Aggregate results
ls *.log | xargs grep "ERROR" | wc -l

# Parallel download and process
cat urls.txt | xargs -P 8 -n 1 sh -c 'curl -s "$1" | jq . > "$(basename $1).json"' _

# Batch database operations
cat ids.txt | xargs -I {} psql -c "DELETE FROM table WHERE id = {}"
```

## 📊 xargs vs Alternatives

| Method | Speed | Parallel | Complex Commands | Safety |
|--------|-------|----------|------------------|--------|
| `xargs` | ⚡ Fast | ✅ `-P` | ✅ | ⚠️ Careful |
| `find -exec` | ⚠️ Slower | ❌ | ✅ | ✅ Safe |
| `find -exec +` | ⚡ Fast | ❌ | ⚠️ Limited | ✅ Safe |
| `while read` | ⚠️ Slow | ❌ | ✅ | ✅ Safe |
| `parallel` | ⚡ Fast | ✅ Better | ✅ | ✅ Safe |

## 🔍 Advanced Usage

### Complex Command Chains

```bash
# Multiple commands per item
cat files.txt | xargs -I {} sh -c 'echo "Processing {}"; wc -l {}; echo "Done"'

# Conditional processing
find . -name "*.txt" | xargs -I {} bash -c '[ -s {} ] && echo "Non-empty: {}"'

# Error handling
cat files.txt | xargs -I {} bash -c 'cp {} /backup/ || echo "Failed: {}"'
```

### Argument Passing

```bash
# Pass multiple args to each command
echo "file1 file2" | xargs -n 2 diff

# Build command with multiple inputs
paste file1.txt file2.txt | xargs -n 2 -I {} bash -c 'echo {}'

# Use as middle arguments
cat files.txt | xargs -I {} diff {} {}.bak
```

### Performance Tuning

```bash
# Optimal parallel jobs
CORES=$(nproc)
cat tasks.txt | xargs -P $CORES -n 1 ./process.sh

# Batch size optimization
find . -name "*.txt" | xargs -n 100 grep "pattern"

# Memory considerations
find . -name "*.log" | xargs -n 10 -P 2 gzip
```

## 📚 Related Commands

- [find](17-find.md) - Often used with xargs
- [parallel](18-xargs.md) - GNU parallel (more powerful)
- [awk](07-awk.md) - Text processing
- [sed](06-sed.md) - Stream editing

## 🎓 Better Alternative: GNU Parallel

```bash
# Install
sudo apt install parallel

# Simple usage
cat files.txt | parallel process {}

# With progress bar
cat urls.txt | parallel --progress wget {}

# Better error handling
cat jobs.txt | parallel --halt soon,fail=1 process {}

# Dry run
cat commands.txt | parallel --dry-run

# Resume on failure
cat tasks.txt | parallel --joblog log.txt --resume process {}
```

---

> **Quick Reference Card**
> ```bash
> xargs command               # Basic usage
> xargs -n 1                  # One arg per command
> xargs -I {} command {}      # Replace string
> xargs -P 4                  # 4 parallel jobs
> xargs -0                    # Null delimiter
> xargs -t                    # Show commands
> xargs -p                    # Prompt before run
> xargs -r                    # Skip if empty
> find -print0 | xargs -0     # Handle spaces
> ```

[← Previous: find](17-find.md) | [Back to Index](index.md) | [Next: jq →](19-jq.md)
