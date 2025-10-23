# sort - Sort Lines of Text Files

[← Previous: tr](09-tr.md) | [Back to Index](index.md) | [Next: uniq →](11-uniq.md)

---

## Overview

`sort` sorts lines of text files alphabetically, numerically, or by custom criteria.

## Syntax

```bash
sort [OPTIONS] [FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-r` | Reverse order | `sort -r file.txt` |
| `-n` | Numeric sort | `sort -n numbers.txt` |
| `-k` | Sort by key/column | `sort -k2 file.txt` |
| `-t` | Field delimiter | `sort -t',' -k2 file.csv` |
| `-u` | Unique (remove duplicates) | `sort -u file.txt` |
| `-h` | Human-numeric sort | `sort -h sizes.txt` |
| `-M` | Month sort | `sort -M months.txt` |
| `-V` | Version sort | `sort -V versions.txt` |
| `-f` | Ignore case | `sort -f file.txt` |
| `-o` | Output file | `sort -o output.txt input.txt` |

## Common Usage

```bash
# Simple alphabetical sort
sort file.txt

# Numeric sort
sort -n numbers.txt

# Reverse sort
sort -r file.txt

# Sort and remove duplicates
sort -u file.txt

# Sort by column (default: whitespace delimiter)
sort -k2 file.txt

# Sort CSV by 2nd column
sort -t',' -k2 file.csv

# Case-insensitive sort
sort -f file.txt
```

## 🔥 Useful Oneliners

```bash
# Sort by file size
ls -l | sort -k5 -n

# Sort by multiple columns
sort -k1,1 -k2,2n file.txt

# Sort IPs numerically
sort -t. -k1,1n -k2,2n -k3,3n -k4,4n ips.txt

# Sort by 3rd column (numeric, reverse)
sort -k3 -nr file.txt

# Human-readable sizes
du -h | sort -h

# Month sort
sort -M months.txt

# Version sort
ls | sort -V

# Randomize lines
sort -R file.txt

# Check if file is sorted
sort -c file.txt

# Sort in-place
sort -o file.txt file.txt

# Stable sort (preserve order of equal items)
sort -s file.txt

# Sort only specific field
sort -k2,2 file.txt

# Case-insensitive unique
sort -fu file.txt

# Sort by field range
sort -k2,4 file.txt

# Descending numeric sort
sort -rn numbers.txt

# Sort by last field
sort -k$NF file.txt  # In shell script

# Sort tabs-separated values
sort -t$'\t' -k2 file.tsv

# Parallel sort (faster on multi-core)
sort --parallel=4 file.txt

# Memory buffer size
sort -S 1G file.txt

# Temporary directory
sort -T /tmp file.txt

# Ignore leading blanks
sort -b file.txt

# Dictionary order (alphanumeric only)
sort -d file.txt
```

## 🔗 Piping Examples

```bash
# Sort command output
ps aux | sort -k3 -rn | head -10  # Top CPU consumers

# Sort and count
cat file.txt | sort | uniq -c | sort -rn

# Find largest files
du -a | sort -rn | head -20

# Sort log by date
cat access.log | sort -t' ' -k4

# Count unique lines (better than sort | uniq)
sort -u file.txt | wc -l

# Sort multiple files
cat file1 file2 file3 | sort

# Extract and sort
grep "ERROR" *.log | cut -d: -f1 | sort -u

# Top 10 most common lines
sort file.txt | uniq -c | sort -rn | head -10
```

## 💡 Pro Tips

### Sort by Specific Column

```bash
# Sort by 2nd column
sort -k2 file.txt

# Sort by 2nd column only (not beyond)
sort -k2,2 file.txt

# Sort by 2nd column numerically
sort -k2,2n file.txt

# Sort by 2nd column (reverse)
sort -k2,2r file.txt

# Sort by 2nd then 3rd column
sort -k2,2 -k3,3n file.txt
```

### Custom Delimiters

```bash
# Comma-separated
sort -t',' -k2 file.csv

# Colon-separated (/etc/passwd)
sort -t':' -k3 -n /etc/passwd

# Tab-separated
sort -t$'\t' -k2 file.tsv

# Multiple character delimiter (use awk first)
cat file.txt | awk -F'::' '{print $2"\t"$0}' | sort -k1 | cut -f2-
```

### Sorting Complex Data

```bash
# IP addresses (properly)
sort -t. -k1,1n -k2,2n -k3,3n -k4,4n ips.txt

# Dates (YYYY-MM-DD)
sort -t'-' -k1,1n -k2,2n -k3,3n dates.txt

# Human-readable sizes (1K, 2M, 3G)
du -h | sort -h

# Version numbers (1.2.10 > 1.2.9)
sort -V versions.txt

# Months
echo -e "March\nJanuary\nDecember" | sort -M
```

## ⚠️ Common Pitfalls

### 1. Lexicographic vs Numeric

```bash
# ❌ Lexicographic: 10 < 2
echo -e "1\n10\n2" | sort
# 1
# 10
# 2

# ✅ Numeric sort
echo -e "1\n10\n2" | sort -n
# 1
# 2
# 10
```

### 2. In-Place Sorting

```bash
# ❌ This empties the file!
sort file.txt > file.txt

# ✅ Use -o flag
sort -o file.txt file.txt

# ✅ Or use temp file
sort file.txt > temp && mv temp file.txt
```

### 3. Locale Issues

```bash
# Set consistent locale for reproducible sorting
LC_ALL=C sort file.txt

# Case-insensitive with locale
LC_ALL=C sort -f file.txt
```

## 🎯 Real-World Examples

### Example 1: Log Analysis

```bash
# Sort access log by time
sort -t' ' -k4 access.log

# Find most common IPs
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn | head -10

# Sort errors by frequency
grep ERROR app.log | sort | uniq -c | sort -rn

# Timeline of events
grep "CRITICAL" *.log | sort -t':' -k1 -k2
```

### Example 2: System Monitoring

```bash
# Top memory consumers
ps aux | sort -k4 -rn | head -10

# Top CPU consumers
ps aux | sort -k3 -rn | head -10

# Largest directories
du -sh */ | sort -h -r

# Sort by disk usage
df -h | sort -k5 -rn
```

### Example 3: Data Processing

```bash
# Sort CSV by column
sort -t',' -k3 -n data.csv

# Sort by multiple criteria
sort -t',' -k2,2 -k3,3rn data.csv

# Remove duplicates from CSV
sort -t',' -k1,1 -u data.csv

# Sort and merge files
sort -m file1.txt file2.txt file3.txt
```

### Example 4: System Administration

```bash
# Sort /etc/passwd by UID
sort -t':' -k3 -n /etc/passwd

# Largest files in directory
find . -type f -exec ls -lh {} \; | sort -k5 -hr | head -20

# Sort network connections
netstat -an | sort -k5

# Process tree by memory
ps aux | sort -k6 -rn | head -20
```

## 📊 Comparison Table

| Sort Type | Flag | Example Input | Output |
|-----------|------|---------------|--------|
| Alphabetic | (default) | Z, a, B | B, Z, a |
| Alphabetic (ignore case) | `-f` | Z, a, B | a, B, Z |
| Numeric | `-n` | 1, 10, 2 | 1, 2, 10 |
| Human-readable | `-h` | 1K, 2M, 1G | 1K, 2M, 1G |
| Version | `-V` | 1.9, 1.10, 1.2 | 1.2, 1.9, 1.10 |
| Month | `-M` | Dec, Jan, Mar | Jan, Mar, Dec |
| Random | `-R` | 1, 2, 3 | 2, 3, 1 (varies) |

## 🔍 Advanced Usage

### Merge Sorted Files

```bash
# Efficiently merge pre-sorted files
sort -m sorted1.txt sorted2.txt sorted3.txt

# Check if file is sorted
sort -c file.txt
echo $?  # 0 if sorted, 1 if not

# Check with diagnostic
sort -c file.txt 2>&1
```

### Performance Tuning

```bash
# Use more memory
sort -S 2G large_file.txt

# Parallel processing
sort --parallel=8 large_file.txt

# Custom temp directory
sort -T /fast/ssd/temp large_file.txt

# Compress temporary files
sort --compress-program=gzip large_file.txt

# Combine options for max performance
sort -S 2G --parallel=8 -T /tmp large_file.txt
```

### Complex Key Specifications

```bash
# Sort by character position
sort -k1.5,1.7 file.txt

# Ignore leading spaces
sort -b -k2 file.txt

# Multiple keys with different options
sort -k1,1 -k2,2nr -k3,3M file.txt

# Only use specific columns for comparison
sort -k2,2n -k3,3r file.txt
```

## 📚 Related Commands

- [uniq](11-uniq.md) - Remove adjacent duplicate lines
- [comm](10-sort.md) - Compare sorted files
- [join](10-sort.md) - Join lines on common field
- [shuf](10-sort.md) - Random permutation

---

> **Quick Reference Card**
> ```bash
> sort file.txt               # Alphabetical sort
> sort -n file.txt            # Numeric sort
> sort -r file.txt            # Reverse sort
> sort -u file.txt            # Unique sort
> sort -k2 file.txt           # Sort by column 2
> sort -t',' -k2 file.csv     # Sort CSV by column 2
> sort -h sizes.txt           # Human-readable sizes
> sort -M months.txt          # Month sort
> sort -V versions.txt        # Version sort
> ```

[← Previous: tr](09-tr.md) | [Back to Index](index.md) | [Next: uniq →](11-uniq.md)
