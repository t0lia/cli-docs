# cut - Cut Out Selected Portions of Lines

[← Previous: awk](07-awk.md) | [Back to Index](index.md) | [Next: tr →](09-tr.md)

---

## Overview

`cut` removes sections from each line of files, extracting columns based on byte position, character position, or delimiter-separated fields.

## Syntax

```bash
cut [OPTIONS] [FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-f` | Select fields | `cut -f1,3 file.txt` |
| `-d` | Field delimiter | `cut -d':' -f1 /etc/passwd` |
| `-c` | Select characters | `cut -c1-10 file.txt` |
| `-b` | Select bytes | `cut -b1-10 file.txt` |
| `--complement` | Invert selection | `cut --complement -f2` |
| `--output-delimiter` | Output delimiter | `cut -f1,2 --output-delimiter='|'` |

## Common Usage

```bash
# Extract first field (default delimiter: tab)
cut -f1 file.txt

# Extract multiple fields
cut -f1,3,5 file.txt

# Extract range of fields
cut -f1-3 file.txt

# Extract from field to end
cut -f3- file.txt

# Custom delimiter
cut -d',' -f2 file.csv

# Extract characters
cut -c1-10 file.txt

# Extract specific columns
cut -c1,5,9 file.txt
```

## 🔥 Useful Oneliners

```bash
# Extract usernames from /etc/passwd
cut -d':' -f1 /etc/passwd

# Extract email domain
echo "user@example.com" | cut -d'@' -f2

# Get first 10 characters
cut -c1-10 file.txt

# Extract CSV columns
cut -d',' -f1,3 data.csv

# Remove first column
cut -f2- file.txt

# Get file extensions
ls | cut -d'.' -f2-

# Extract IP octets
echo "192.168.1.1" | cut -d'.' -f1-2

# Process PS output
ps aux | cut -c1-50

# Extract time from log
cut -d' ' -f4 access.log | cut -d':' -f1

# Get date components
date | cut -d' ' -f2,3,6

# Extract columns with custom output delimiter
cut -d',' -f1,2 --output-delimiter=' | ' file.csv

# All except specific field
cut --complement -f2 file.txt

# Extract PATH components
echo $PATH | tr ':' '\n' | cut -d'/' -f2-3
```

## 🔗 Piping Examples

```bash
# Chain with grep
grep "pattern" file.txt | cut -d':' -f2

# Process with sort
cut -d',' -f1 data.csv | sort | uniq

# Count unique values
cut -d' ' -f1 access.log | sort | uniq -c

# Extract and filter
cat file.txt | cut -f2 | grep "^[0-9]"

# Complex pipeline
ps aux | tail -n +2 | cut -c66- | sort | uniq -c

# Extract IPs and count
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn | head -10
```

## 💡 Pro Tips

### Multiple Delimiters with tr

```bash
# Cut doesn't support multiple delimiters, use tr first
cat file.txt | tr ' :' '\t' | cut -f2
```

### Combining with awk for Complex Tasks

```bash
# awk is more powerful for complex field extraction
awk -F',' '{print $1, $3}' data.csv

# But cut is faster for simple tasks
cut -d',' -f1,3 data.csv
```

### Working with Fixed-Width Files

```bash
# Extract columns from fixed-width format
cut -c1-10,20-30,40-50 fixed_width.txt

# PS output (fixed width)
ps aux | cut -c1-15,50-65
```

## ⚠️ Common Pitfalls

### 1. Delimiter Issues

```bash
# ❌ Default delimiter is TAB, not space
cut -f2 space_separated.txt  # Won't work!

# ✅ Specify space delimiter
cut -d' ' -f2 space_separated.txt
```

### 2. Multiple Delimiters

```bash
# ❌ cut doesn't support multiple delimiters
cut -d' :' -f2 file.txt  # Error!

# ✅ Use tr to normalize first
cat file.txt | tr ':' ' ' | cut -d' ' -f2

# ✅ Or use awk
awk -F'[ :]' '{print $2}' file.txt
```

### 3. Empty Fields

```bash
# ⚠️ Multiple delimiters treated as empty fields
echo "a  b" | cut -d' ' -f2  # Returns empty, not "b"

# ✅ Handle with awk or tr
echo "a  b" | tr -s ' ' | cut -d' ' -f2
```

## 🎯 Real-World Examples

### Example 1: System Administration

```bash
# List all users
cut -d':' -f1 /etc/passwd

# Get user IDs
cut -d':' -f1,3 /etc/passwd

# Extract shell types
cut -d':' -f7 /etc/passwd | sort | uniq -c

# Get groups
cut -d':' -f1 /etc/group
```

### Example 2: Log Processing

```bash
# Extract IP addresses from Apache logs
cut -d' ' -f1 access.log | sort | uniq -c | sort -rn

# Get request methods
cut -d'"' -f2 access.log | cut -d' ' -f1 | sort | uniq -c

# Extract URLs
cut -d'"' -f2 access.log | cut -d' ' -f2

# Get HTTP status codes
cut -d' ' -f9 access.log | sort | uniq -c
```

### Example 3: CSV Data Processing

```bash
# Extract specific columns
cut -d',' -f1,3,5 data.csv

# Remove header and get column
tail -n +2 data.csv | cut -d',' -f2

# Get column with different output delimiter
cut -d',' -f1,2,3 --output-delimiter=$'\t' data.csv

# Combine columns
cut -d',' -f1,2 data.csv | sed 's/,/ /'
```

### Example 4: Text Manipulation

```bash
# Get first word of each line
cut -d' ' -f1 file.txt

# Extract initials
cut -c1 names.txt | tr '\n' '.'

# Truncate long lines
cut -c1-80 file.txt

# Extract filename without extension
ls | cut -d'.' -f1
```

## 📊 cut vs awk vs sed

| Feature | cut | awk | sed |
|---------|-----|-----|-----|
| Simple field extraction | ✅ Best | ✅ | ⚠️ |
| Multiple delimiters | ❌ | ✅ | ⚠️ |
| Math operations | ❌ | ✅ | ❌ |
| Pattern matching | ❌ | ✅ | ✅ |
| Speed | ✅ Fast | ⚠️ | ⚠️ |
| Complexity | Simple | Complex | Medium |

## 🔍 Advanced Usage

### Character vs Byte Mode

```bash
# Character mode (UTF-8 aware)
echo "Hello 世界" | cut -c1-7

# Byte mode (not UTF-8 aware)
echo "Hello 世界" | cut -b1-7
```

### Ranges and Lists

```bash
# Single field
cut -f3 file.txt

# Multiple specific fields
cut -f1,3,5 file.txt

# Range
cut -f1-5 file.txt

# From field to end
cut -f3- file.txt

# From start to field
cut -f-3 file.txt

# Complex combination
cut -f1,3-5,7,9- file.txt
```

### Output Formatting

```bash
# Custom output delimiter
cut -d',' -f1,2,3 --output-delimiter=' | ' data.csv

# Tab to comma
cut -f1,2,3 --output-delimiter=',' data.tsv

# Space-separated output
cut -d':' -f1,3 --output-delimiter=' ' /etc/passwd
```

## 📚 Related Commands

- [awk](07-awk.md) - More powerful field processing
- [grep](05-grep.md) - Pattern searching
- [sed](06-sed.md) - Stream editing
- [tr](09-tr.md) - Character translation
- [paste](08-cut.md) - Merge lines

---

> **Quick Reference Card**
> ```bash
> cut -f1 file                   # First field (tab-delimited)
> cut -d',' -f1,3 file          # CSV columns 1 and 3
> cut -d':' -f1 /etc/passwd     # Extract usernames
> cut -c1-10 file               # First 10 characters
> cut -f2- file                 # All except first field
> cut --complement -f2 file     # All except field 2
> cut -d',' -f1,2 --output-delimiter='\t' # Custom output
> ```

[← Previous: awk](07-awk.md) | [Back to Index](index.md) | [Next: tr →](09-tr.md)
