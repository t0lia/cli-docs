# awk - Pattern Scanning and Processing Language

[← Previous: sed](06-sed.md) | [Back to Index](index.md) | [Next: cut →](08-cut.md)

---

## Overview

`awk` is a powerful programming language designed for text processing and data extraction. Named after its creators: **A**ho, **W**einberger, and **K**ernighan.

## Syntax

```bash
awk 'PATTERN {ACTION}' file
awk -F'delimiter' 'PATTERN {ACTION}' file
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-F` | Field separator | `awk -F',' '{print $1}' file.csv` |
| `-v` | Set variable | `awk -v var=value '{print var, $1}'` |
| `-f` | Read script from file | `awk -f script.awk file.txt` |

## Built-in Variables

| Variable | Description |
|----------|-------------|
| `$0` | Entire line |
| `$1, $2, ...` | Field 1, 2, etc. |
| `NF` | Number of fields |
| `NR` | Current record number |
| `FNR` | Record number in current file |
| `FS` | Field separator (default: space/tab) |
| `OFS` | Output field separator |
| `RS` | Record separator (default: newline) |
| `ORS` | Output record separator |
| `FILENAME` | Current filename |

## Common Usage

### Basic Field Extraction

```bash
# Print first column
awk '{print $1}' file.txt

# Print multiple columns
awk '{print $1, $3}' file.txt

# Print last column
awk '{print $NF}' file.txt

# Print second to last
awk '{print $(NF-1)}' file.txt

# Print with custom delimiter
awk -F',' '{print $1, $2}' file.csv
```

## 🔥 Useful Oneliners

```bash
# Sum column values
awk '{sum += $1} END {print sum}' numbers.txt

# Average
awk '{sum += $1; count++} END {print sum/count}' numbers.txt

# Print lines longer than 80 characters
awk 'length > 80' file.txt

# Print line numbers
awk '{print NR, $0}' file.txt

# Print only non-empty lines
awk 'NF > 0' file.txt

# Remove duplicate lines (like uniq)
awk '!seen[$0]++' file.txt

# Print specific line (line 5)
awk 'NR==5' file.txt

# Print range (lines 5-10)
awk 'NR>=5 && NR<=10' file.txt

# Count lines (like wc -l)
awk 'END {print NR}' file.txt

# Print every 3rd line
awk 'NR % 3 == 0' file.txt

# Swap first two columns
awk '{print $2, $1}' file.txt

# Add line numbers with formatting
awk '{printf "%3d: %s\n", NR, $0}' file.txt

# Convert CSV to TSV
awk -F',' '{print $1"\t"$2"\t"$3}' file.csv

# Print lines between patterns
awk '/START/,/END/' file.txt

# Count occurrences
awk '{count[$1]++} END {for (word in count) print word, count[word]}' file.txt

# Find max value
awk 'BEGIN {max=0} {if ($1>max) max=$1} END {print max}' numbers.txt

# Find min value
awk 'BEGIN {min=999999} {if ($1<min) min=$1} END {print min}' numbers.txt

# Calculate percentage
awk '{print $1, ($1/total)*100"%"}' total=100 file.txt

# Print columns in reverse
awk '{for(i=NF;i>=1;i--) printf "%s ", $i; print ""}' file.txt

# Remove specific column (column 2)
awk '{$2=""; print $0}' file.txt

# Conditional printing
awk '$3 > 100 {print $1, $2}' file.txt

# Multiple conditions
awk '$1 > 50 && $2 < 100 {print}' file.txt

# Pattern matching
awk '/ERROR/ {print $0}' log.txt

# NOT matching pattern
awk '!/DEBUG/ {print}' log.txt

# Field-specific pattern
awk '$2 ~ /pattern/ {print}' file.txt

# Case-insensitive matching
awk 'tolower($0) ~ /error/' log.txt

# Extract fields with regex
awk 'match($0, /[0-9]+/) {print substr($0, RSTART, RLENGTH)}' file.txt
```

## 🔗 Piping Examples

```bash
# Process ps output
ps aux | awk '{print $2, $11}'  # PID and command

# Filter and sum
cat numbers.txt | awk '$1 > 10 {sum += $1} END {print sum}'

# Network statistics
netstat -an | awk '/ESTABLISHED/ {count++} END {print count}'

# Disk usage summary
df -h | awk '{sum += $3} END {print sum}'

# Process log files
tail -f app.log | awk '/ERROR/ {print strftime("%Y-%m-%d %H:%M:%S"), $0}'

# Extract and count IPs
cat access.log | awk '{print $1}' | sort | uniq -c | sort -rn

# Complex pipeline
cat data.txt | awk -F',' '{print $1, $3}' | sort | uniq
```

## 💡 Pro Tips

### BEGIN and END Blocks

```bash
# BEGIN: executed before processing
awk 'BEGIN {print "Starting..."} {print $1} END {print "Done!"}' file.txt

# Initialize variables
awk 'BEGIN {sum=0; FS=","} {sum += $1} END {print "Total:", sum}' file.csv

# Print header
awk 'BEGIN {print "Name\tAge\tCity"} {print $1"\t"$2"\t"$3}' data.txt

# Set up formatting
awk 'BEGIN {OFS="\t"} {print $1, $2, $3}' file.txt
```

### Arrays

```bash
# Count occurrences
awk '{count[$1]++} END {for (i in count) print i, count[i]}' file.txt

# Sum by key
awk '{sum[$1] += $2} END {for (i in sum) print i, sum[i]}' data.txt

# Unique values
awk '{a[$1]++} END {for (i in a) print i}' file.txt

# Array length
awk '{a[$1]++} END {print length(a)}' file.txt
```

### String Functions

```bash
# Length
awk '{print length($1)}' file.txt

# Substring
awk '{print substr($1, 1, 5)}' file.txt

# Uppercase
awk '{print toupper($1)}' file.txt

# Lowercase
awk '{print tolower($1)}' file.txt

# String replace
awk '{gsub(/old/, "new"); print}' file.txt

# Split string
awk '{split($1, arr, ":"); print arr[1], arr[2]}' file.txt

# Index of substring
awk '{print index($1, "substring")}' file.txt
```

### Math Functions

```bash
# Square root
awk '{print sqrt($1)}' numbers.txt

# Power
awk '{print $1 ** 2}' numbers.txt

# Round
awk '{print int($1 + 0.5)}' numbers.txt

# Random number
awk 'BEGIN {srand(); print int(rand()*100)}'

# Absolute value
awk '{print ($1 < 0) ? -$1 : $1}' numbers.txt
```

## ⚠️ Common Pitfalls

### 1. Field Separator

```bash
# ❌ Default separator is whitespace
awk '{print $2}' file.csv  # Won't work for CSV

# ✅ Specify delimiter
awk -F',' '{print $2}' file.csv
```

### 2. Floating Point

```bash
# ❌ Integer division
awk '{print 10/3}'  # Prints 3.33333

# ✅ Force float
awk '{print 10.0/3}'  # More control
```

### 3. Array Iteration Order

```bash
# ⚠️ Unordered by default
awk '{a[$1]++} END {for (i in a) print i, a[i]}'

# ✅ Sort if order matters
awk '{a[$1]++} END {for (i in a) print i, a[i]}' | sort -k2 -rn
```

## 🎯 Real-World Examples

### Example 1: Log Analysis

```bash
# Count HTTP status codes
awk '{print $9}' access.log | sort | uniq -c | sort -rn

# Average response time
awk '{sum += $10; count++} END {print sum/count}' access.log

# Requests per IP
awk '{ip[$1]++} END {for (i in ip) print ip[i], i}' access.log | sort -rn

# Bandwidth usage by IP
awk '{bytes[$1] += $10} END {for (ip in bytes) print ip, bytes[ip]/1024/1024 "MB"}' access.log
```

### Example 2: CSV Processing

```bash
# Extract columns from CSV
awk -F',' '{print $1, $3}' data.csv

# Skip header
awk -F',' 'NR > 1 {print $1, $2}' data.csv

# Filter rows
awk -F',' '$3 > 100 {print}' data.csv

# Calculate column sum
awk -F',' '{sum += $2} END {print sum}' data.csv

# Add calculated column
awk -F',' '{print $0, $2*$3}' data.csv
```

### Example 3: System Monitoring

```bash
# Memory usage by process
ps aux | awk '{mem[$11] += $6} END {for (proc in mem) print proc, mem[proc]/1024 "MB"}'

# CPU usage summary
ps aux | awk '{cpu += $3} END {print "Total CPU:", cpu "%"}'

# Top memory consumers
ps aux | awk 'NR > 1 {print $6, $11}' | sort -rn | head -10

# Network connections by state
netstat -an | awk '/tcp/ {state[$6]++} END {for (s in state) print s, state[s]}'
```

### Example 4: Data Transformation

```bash
# Transpose rows to columns
awk '{for (i=1; i<=NF; i++) a[NR,i]=$i; max=(NF>max?NF:max)} END {for (i=1; i<=max; i++) {for (j=1; j<=NR; j++) printf "%s ", a[j,i]; print ""}}' file.txt

# JSON to CSV (simple)
awk -F'[",:]' '{print $4, $8, $12}' simple.json

# Add running total
awk '{sum += $1; print $0, sum}' numbers.txt

# Calculate differences
awk 'NR>1 {print $0, $1-prev} {prev=$1}' numbers.txt
```

## 📊 awk vs Other Tools

| Feature | awk | sed | grep | cut |
|---------|-----|-----|------|-----|
| Pattern matching | ✅ | ✅ | ✅ Best | ❌ |
| Field processing | ✅ Best | ⚠️ | ❌ | ✅ |
| Math operations | ✅ Best | ❌ | ❌ | ❌ |
| Control flow | ✅ Best | ⚠️ | ❌ | ❌ |
| Find & replace | ✅ | ✅ Best | ❌ | ❌ |

## 🔍 Advanced Scripts

### Multi-file Processing

```bash
# Process multiple files with filename
awk '{print FILENAME, $1}' file1 file2 file3

# Per-file statistics
awk '{sum += $1} ENDFILE {print FILENAME, sum; sum=0}' *.txt

# Merge files by key
awk 'NR==FNR {a[$1]=$2; next} {print $0, a[$1]}' file1 file2
```

### Complex Scripts

```bash
# Multi-line awk script
awk '
BEGIN {
    FS = ","
    OFS = "\t"
    print "Name", "Total"
}
{
    sum[$1] += $2
}
END {
    for (name in sum) {
        print name, sum[name]
    }
}
' data.csv

# External script file (script.awk)
# {
#     if ($3 > 100) {
#         print $1, $2
#         count++
#     }
# }
# END {
#     print "Total:", count
# }

awk -f script.awk data.txt
```

## 📚 Related Commands

- [sed](06-sed.md) - Stream editor
- [grep](05-grep.md) - Pattern searching
- [cut](08-cut.md) - Column extraction
- [sort](10-sort.md) - Sort lines

---

> **Quick Reference Card**
> ```bash
> awk '{print $1}' file          # Print column 1
> awk -F',' '{print $2}' file    # CSV column 2
> awk '{sum+=$1} END {print sum}' # Sum column
> awk 'NR==5' file               # Line 5
> awk '$3 > 100' file            # Filter rows
> awk '{print NR, $0}' file      # Line numbers
> awk '{a[$1]++} END {for(i in a) print i, a[i]}' # Count
> ```

[← Previous: sed](06-sed.md) | [Back to Index](index.md) | [Next: cut →](08-cut.md)
