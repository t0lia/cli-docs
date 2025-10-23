# uniq - Report or Omit Repeated Lines

[← Previous: sort](10-sort.md) | [Back to Index](index.md) | [Next: head & tail →](12-head-tail.md)

---

## Overview

`uniq` filters adjacent matching lines from input. **Important**: Lines must be adjacent to be considered duplicates, so input is usually sorted first.

## Syntax

```bash
uniq [OPTIONS] [INPUT [OUTPUT]]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-c` | Count occurrences | `uniq -c file.txt` |
| `-d` | Show only duplicates | `uniq -d file.txt` |
| `-u` | Show only unique lines | `uniq -u file.txt` |
| `-i` | Ignore case | `uniq -i file.txt` |
| `-f N` | Skip first N fields | `uniq -f 2 file.txt` |
| `-s N` | Skip first N characters | `uniq -s 5 file.txt` |
| `-w N` | Compare only N characters | `uniq -w 10 file.txt` |

## Common Usage

```bash
# Remove adjacent duplicates
sort file.txt | uniq

# Count occurrences
sort file.txt | uniq -c

# Show only duplicated lines
sort file.txt | uniq -d

# Show only unique lines
sort file.txt | uniq -u

# Case-insensitive
sort file.txt | uniq -i

# Sort and deduplicate (combine in one command)
sort -u file.txt  # Equivalent to sort | uniq
```

## 🔥 Useful Oneliners

```bash
# Count most common lines
sort file.txt | uniq -c | sort -rn

# Find duplicate lines
sort file.txt | uniq -d

# Count unique lines
sort file.txt | uniq | wc -l

# Most common words in file
tr -s '[:space:]' '\n' < file.txt | sort | uniq -c | sort -rn | head -10

# Find unique IPs in log
cut -d' ' -f1 access.log | sort | uniq

# Count by IP address
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn

# Lines appearing only once
sort file.txt | uniq -u

# Lines appearing more than once
sort file.txt | uniq -d

# Count lines ignoring first 2 fields
sort file.txt | uniq -f 2 -c

# Ignore case when finding duplicates
sort -f file.txt | uniq -i -d

# Skip first 10 characters
sort file.txt | uniq -s 10

# Compare only first 20 characters
sort file.txt | uniq -w 20

# Show count of each unique line sorted by frequency
sort file.txt | uniq -c | sort -n

# Find files with duplicate content
find . -type f -exec md5sum {} \; | sort | uniq -w 32 -d

# Unique email domains
cut -d'@' -f2 emails.txt | sort | uniq

# Count HTTP status codes
cut -d' ' -f9 access.log | sort | uniq -c

# Find users logged in multiple times
who | awk '{print $1}' | sort | uniq -d

# Lines that appear exactly twice
sort file.txt | uniq -c | awk '$1 == 2 {print $2}'
```

## 🔗 Piping Examples

```bash
# Classic pattern: sort then uniq
cat file.txt | sort | uniq

# Count and sort by frequency
cat file.txt | sort | uniq -c | sort -rn

# Find top 10 most common lines
cat file.txt | sort | uniq -c | sort -rn | head -10

# Unique lines from multiple files
cat file1 file2 file3 | sort | uniq

# Compare directories
ls dir1 > list1
ls dir2 > list2
sort list1 list2 | uniq -u

# Extract unique values
grep "pattern" *.log | cut -d: -f2 | sort | uniq

# Count unique error types
grep ERROR log.txt | cut -d' ' -f4- | sort | uniq -c
```

## 💡 Pro Tips

### uniq vs sort -u

```bash
# These are similar but not identical:
sort file.txt | uniq      # More flexible (can use -c, -d, etc.)
sort -u file.txt          # Faster for simple deduplication

# Benchmark shows sort -u is faster:
time sort -u large.txt > /dev/null
time sort large.txt | uniq > /dev/null
```

### Skip Fields

```bash
# Skip first field (compare from 2nd field onwards)
echo -e "1 apple\n2 apple\n3 banana" | uniq -f 1 -c
# Output:
#   2 1 apple
#   1 3 banana

# Skip first 2 fields
uniq -f 2 file.txt
```

### Partial Line Comparison

```bash
# Compare only first 10 characters
sort file.txt | uniq -w 10

# Skip first 5 characters, then compare
sort file.txt | uniq -s 5

# Combine: skip 5, compare 10
sort file.txt | uniq -s 5 -w 10
```

## ⚠️ Common Pitfalls

### 1. Forgetting to Sort

```bash
# ❌ Won't work correctly - duplicates must be adjacent
uniq file.txt

# ✅ Sort first
sort file.txt | uniq

# ✅ Or use sort -u
sort -u file.txt
```

### 2. Case Sensitivity

```bash
# ❌ Treats these as different
echo -e "apple\nApple\nAPPLE" | sort | uniq
# Output: APPLE, Apple, apple

# ✅ Case-insensitive
echo -e "apple\nApple\nAPPLE" | sort -f | uniq -i
# Output: apple (or first occurrence)
```

### 3. Count Format

```bash
# uniq -c output has leading spaces
sort file.txt | uniq -c
#   3 apple
#   2 banana

# To process further, trim spaces:
sort file.txt | uniq -c | sed 's/^ *//' | sort -rn
```

## 🎯 Real-World Examples

### Example 1: Log Analysis

```bash
# Most common errors
grep ERROR app.log | sort | uniq -c | sort -rn | head -10

# Unique IPs accessing site
cut -d' ' -f1 access.log | sort | uniq | wc -l

# Count requests per IP
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn

# Find IPs with single request (possible scanners)
cut -d' ' -f1 access.log | sort | uniq -c | awk '$1 == 1' | wc -l

# Most accessed URLs
cut -d'"' -f2 access.log | cut -d' ' -f2 | sort | uniq -c | sort -rn | head -20
```

### Example 2: Data Cleaning

```bash
# Remove duplicate rows from CSV (by first column)
sort -t',' -k1,1 data.csv | uniq -f 1

# Find duplicate emails
cut -d',' -f3 users.csv | sort | uniq -d

# Count unique users
cut -d',' -f2 events.csv | sort | uniq | wc -l

# Identify records appearing multiple times
sort data.txt | uniq -c | awk '$1 > 1'
```

### Example 3: System Administration

```bash
# Unique users logged in
who | cut -d' ' -f1 | sort | uniq

# Count login sessions per user
who | cut -d' ' -f1 | sort | uniq -c

# Unique shells in use
cut -d: -f7 /etc/passwd | sort | uniq -c

# Processes by name
ps aux | awk '{print $11}' | sort | uniq -c | sort -rn

# Unique listening ports
netstat -tuln | awk '{print $4}' | cut -d: -f2 | sort -n | uniq
```

### Example 4: Text Analysis

```bash
# Word frequency
tr -cs 'A-Za-z' '\n' < book.txt | tr A-Z a-z | sort | uniq -c | sort -rn | head -20

# Unique words count
tr -cs 'A-Za-z' '\n' < book.txt | tr A-Z a-z | sort | uniq | wc -l

# Lines appearing exactly once
sort file.txt | uniq -u

# Most common first words
cut -d' ' -f1 text.txt | sort | uniq -c | sort -rn
```

## 📊 Comparison Table

| Command | Purpose | Requirement |
|---------|---------|-------------|
| `uniq` | Remove adjacent duplicates | Must be sorted |
| `uniq -c` | Count occurrences | Must be sorted |
| `uniq -d` | Show only duplicates | Must be sorted |
| `uniq -u` | Show only unique | Must be sorted |
| `sort -u` | Sort and deduplicate | Faster than sort\|uniq |
| `awk '!seen[$0]++'` | Deduplicate (any order) | No sort needed |

## 🔍 Advanced Usage

### Finding Differences

```bash
# Lines in file1 but not in file2
sort file1 file2 file2 | uniq -u

# Lines common to both files
sort file1 file2 | uniq -d

# Better: use comm for this
comm -23 <(sort file1) <(sort file2)
```

### Complex Counting

```bash
# Show only lines appearing N times
sort file.txt | uniq -c | awk '$1 == 3'  # Exactly 3 times
sort file.txt | uniq -c | awk '$1 >= 5'  # At least 5 times
sort file.txt | uniq -c | awk '$1 <= 2'  # At most 2 times

# Percentage distribution
sort file.txt | uniq -c | \
  awk '{count[$2]=$1; sum+=$1} END {for (i in count) printf "%s: %.2f%%\n", i, (count[i]/sum)*100}'
```

### Field-based Deduplication

```bash
# Deduplicate by specific field
awk -F',' '!seen[$2]++' file.csv  # By 2nd field, keep first
sort -t',' -k2,2 -u file.csv      # By 2nd field, arbitrary order

# Keep last occurrence instead of first
tac file.txt | sort | uniq | tac
```

## 📚 Related Commands

- [sort](10-sort.md) - Sort lines
- [comm](11-uniq.md) - Compare sorted files line by line
- [join](11-uniq.md) - Join lines on common field
- [awk](07-awk.md) - More flexible deduplication

## 🎓 Alternative: awk for Deduplication

```bash
# Deduplicate without sorting (preserves order)
awk '!seen[$0]++' file.txt

# Count occurrences without sorting
awk '{count[$0]++} END {for (line in count) print count[line], line}' file.txt

# Show only duplicates
awk 'count[$0]++ == 1' file.txt

# Show only unique
awk 'count[$0]++ == 0; END {for (line in count) if (count[line] == 1) print line}' file.txt
```

---

> **Quick Reference Card**
> ```bash
> sort file | uniq              # Remove duplicates
> sort file | uniq -c           # Count occurrences
> sort file | uniq -d           # Show only duplicates
> sort file | uniq -u           # Show only unique
> sort file | uniq -c | sort -rn # Most common lines
> sort -u file                  # Faster deduplicate
> uniq -i file                  # Case-insensitive
> uniq -f 2 file                # Skip first 2 fields
> ```

[← Previous: sort](10-sort.md) | [Back to Index](index.md) | [Next: head & tail →](12-head-tail.md)
