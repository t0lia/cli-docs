# sed - Stream Editor

[← Previous: grep](05-grep.md) | [Back to Index](index.md) | [Next: awk →](07-awk.md)

---

## Overview

`sed` (Stream EDitor) is a powerful text processing tool that performs find-and-replace operations, deletions, insertions, and other text transformations on streams of text.

## Syntax

```bash
sed [OPTIONS] 'SCRIPT' [INPUT-FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-i` | Edit files in-place | `sed -i 's/old/new/g' file.txt` |
| `-e` | Multiple commands | `sed -e 's/a/A/' -e 's/b/B/'` |
| `-n` | Suppress automatic output | `sed -n '5p' file.txt` |
| `-r` or `-E` | Extended regex | `sed -E 's/(foo|bar)/baz/'` |
| `-i.bak` | In-place with backup | `sed -i.bak 's/old/new/' file` |

## Common Usage

### Basic Substitution

```bash
# Replace first occurrence
sed 's/old/new/' file.txt

# Replace all occurrences (global)
sed 's/old/new/g' file.txt

# Replace only on line 5
sed '5s/old/new/' file.txt

# Replace from line 10 to 20
sed '10,20s/old/new/g' file.txt

# Case-insensitive replacement
sed 's/old/new/gi' file.txt
```

## 🔥 Useful Oneliners

```bash
# Delete blank lines
sed '/^$/d' file.txt

# Delete specific line (line 5)
sed '5d' file.txt

# Delete range (lines 10-20)
sed '10,20d' file.txt

# Delete lines matching pattern
sed '/pattern/d' file.txt

# Print specific line
sed -n '5p' file.txt

# Print range
sed -n '10,20p' file.txt

# Print lines matching pattern
sed -n '/pattern/p' file.txt

# Insert line before match
sed '/pattern/i\New line before' file.txt

# Insert line after match
sed '/pattern/a\New line after' file.txt

# Replace line entirely
sed '/pattern/c\Replacement line' file.txt

# Add line numbers
sed = file.txt | sed 'N;s/\n/\t/'

# Double space a file
sed 'G' file.txt

# Remove double spacing
sed 'n;d' file.txt

# In-place edit
sed -i 's/old/new/g' file.txt

# In-place with backup
sed -i.bak 's/old/new/g' file.txt

# Multiple replacements
sed 's/cat/dog/g; s/bird/plane/g' file.txt

# Remove trailing whitespace
sed 's/[[:space:]]*$//' file.txt

# Remove leading whitespace
sed 's/^[[:space:]]*//' file.txt

# Remove both leading and trailing whitespace
sed 's/^[[:space:]]*//; s/[[:space:]]*$//' file.txt

# Convert DOS to Unix line endings
sed 's/\r$//' file.txt

# Convert Unix to DOS line endings
sed 's/$/\r/' file.txt

# Print lines between two patterns
sed -n '/START/,/END/p' file.txt

# Delete lines between patterns
sed '/START/,/END/d' file.txt

# Add prefix to each line
sed 's/^/PREFIX: /' file.txt

# Add suffix to each line
sed 's/$/ SUFFIX/' file.txt

# Extract emails
sed -n 's/.*\([a-zA-Z0-9._%+-]\+@[a-zA-Z0-9.-]\+\.[a-zA-Z]\{2,\}\).*/\1/p' file.txt

# Comment out lines
sed 's/^/# /' code.txt

# Uncomment lines
sed 's/^# //' code.txt

# Replace multiple spaces with single space
sed 's/  */ /g' file.txt

# Remove HTML tags
sed 's/<[^>]*>//g' file.html

# Print lines with line numbers
sed '=' file.txt | sed 'N; s/\n/: /'
```

## 🔗 Piping Examples

```bash
# Chain with other commands
cat file.txt | sed 's/old/new/g' | grep "pattern"

# Multiple sed commands
cat file.txt | sed 's/a/A/g' | sed 's/b/B/g'

# Process and save
cat input.txt | sed 's/old/new/g' > output.txt

# Real-time log processing
tail -f app.log | sed 's/ERROR/\x1b[31mERROR\x1b[0m/g'

# Extract and transform
grep "pattern" file.txt | sed 's/^.*: //' | sort

# Complex pipeline
cat data.txt | sed 's/,/\n/g' | sort | uniq | sed 's/^/  - /'
```

## 💡 Pro Tips

### Advanced Substitution

```bash
# Use different delimiter (useful for paths)
sed 's|/old/path|/new/path|g' file.txt
sed 's#old#new#g' file.txt

# Backreferences
sed 's/\(pattern\)/[\1]/' file.txt  # Wraps pattern in brackets
sed -E 's/([0-9]+)/Number: \1/' file.txt

# Replace with regex groups
sed -E 's/([a-z]+)@([a-z]+)/\2@\1/' emails.txt

# Case conversion (GNU sed)
sed 's/.*/\U&/' file.txt  # Uppercase
sed 's/.*/\L&/' file.txt  # Lowercase
sed 's/\b\(.\)/\U\1/g' file.txt  # Title case
```

### Address Ranges

```bash
# Specific lines
sed '5s/old/new/' file.txt  # Line 5 only
sed '5,10s/old/new/' file.txt  # Lines 5-10
sed '5,$s/old/new/' file.txt  # Line 5 to end

# Pattern ranges
sed '/START/,/END/s/old/new/' file.txt

# Negation
sed '5!s/old/new/' file.txt  # All except line 5
sed '/pattern/!s/old/new/' file.txt  # Lines not matching
```

### Hold and Pattern Space

```bash
# Reverse lines
sed '1!G;h;$!d' file.txt

# Remove duplicate consecutive lines
sed '$!N; /^\(.*\)\n\1$/!P; D' file.txt

# Join lines
sed ':a;N;$!ba;s/\n/ /g' file.txt

# Append next line to pattern space
sed 'N;s/\n/ /' file.txt
```

## ⚠️ Common Pitfalls

### 1. In-place Editing

```bash
# ❌ macOS requires argument for -i
sed -i 's/old/new/g' file.txt  # Error on macOS

# ✅ Portable version
sed -i.bak 's/old/new/g' file.txt  # Works on both
# or
sed -i '' 's/old/new/g' file.txt  # macOS empty backup
```

### 2. Special Characters

```bash
# ❌ Special chars need escaping
sed 's/file.txt/other.txt/' log.txt  # . matches any char

# ✅ Escape special characters
sed 's/file\.txt/other\.txt/' log.txt

# ✅ Use different delimiter
sed 's|file.txt|other.txt|' log.txt
```

### 3. Greedy Matching

```bash
# ❌ Greedy by default
echo "abc123def456" | sed 's/[a-z]*//' # Removes only abc

# ✅ Use correct pattern
echo "abc123def456" | sed 's/[a-z]*//g' # Removes all letters
```

## 🎯 Real-World Examples

### Example 1: Configuration File Editing

```bash
# Update config value
sed -i 's/^port=.*/port=8080/' config.ini

# Add config if not exists
sed -i '/^port=/!s/$/\nport=8080/' config.ini

# Comment out line
sed -i 's/^DEBUG=.*/# &/' .env

# Uncomment line
sed -i 's/^# *\(DEBUG=\)/\1/' .env

# Change between different values
sed -i 's/environment=dev/environment=prod/' config.yml
```

### Example 2: Log Processing

```bash
# Extract IP addresses and clean up
sed -n 's/^.*from \([0-9.]*\).*$/\1/p' auth.log

# Add timestamp prefix
sed "s/^/$(date '+%Y-%m-%d %H:%M:%S') /" log.txt

# Mask sensitive data
sed 's/password=\([^ ]*\)/password=****/g' app.log

# Format log levels
sed 's/ERROR/\x1b[31mERROR\x1b[0m/; s/WARN/\x1b[33mWARN\x1b[0m/' app.log
```

### Example 3: Code Refactoring

```bash
# Rename function calls
sed -i 's/oldFunction(/newFunction(/g' *.js

# Update import statements
sed -i "s|from '@/old|from '@/new|" **/*.ts

# Add semicolons
sed -i 's/\([^;{]\)$/\1;/' code.js

# Convert var to let
sed -i 's/\bvar\b/let/g' *.js
```

### Example 4: Data Transformation

```bash
# CSV column swap
sed -E 's/([^,]*),([^,]*)/\2,\1/' data.csv

# Add quotes to CSV fields
sed 's/\([^,]*\)/"\1"/g' data.csv

# Convert JSON to readable format
sed 's/{/{\n  /g; s/,/,\n  /g; s/}/\n}/g' data.json

# Extract data between tags
sed -n 's/.*<title>\(.*\)<\/title>.*/\1/p' page.html
```

## 📊 Command Comparison

| Task | sed | awk | grep |
|------|-----|-----|------|
| Find & replace | ✅ Best | ⚠️ Possible | ❌ |
| Pattern matching | ✅ | ✅ | ✅ Best |
| Column operations | ⚠️ Limited | ✅ Best | ❌ |
| In-place edit | ✅ | ❌ | ❌ |
| Complex logic | ⚠️ Limited | ✅ | ❌ |

## 🔍 Advanced Scripts

### Multi-line Operations

```bash
# Join continuation lines
sed ':a;/\\$/N;s/\\\n//;ta' file.txt

# Paragraph processing
sed '/^$/q' file.txt  # First paragraph

# Replace across lines
sed ':a;N;$!ba;s/\n/ /g' file.txt
```

### Conditional Processing

```bash
# If pattern exists, replace
sed '/ERROR/{s/$/[CRITICAL]/}' log.txt

# If pattern exists, delete next line
sed '/pattern/{n;d}' file.txt

# Process block between patterns
sed '/START/,/END/{s/old/new/g}' file.txt
```

## 📚 Related Commands

- [grep](05-grep.md) - Pattern searching
- [awk](07-awk.md) - Pattern scanning
- [tr](09-tr.md) - Character translation
- [cut](08-cut.md) - Column extraction

---

> **Quick Reference Card**
> ```bash
> sed 's/old/new/'           # Replace first
> sed 's/old/new/g'          # Replace all
> sed -i 's/old/new/g' file  # In-place edit
> sed '5d' file              # Delete line 5
> sed '/pattern/d' file      # Delete matching
> sed -n '5,10p' file        # Print lines 5-10
> sed '/^$/d' file           # Delete blank lines
> sed 's/[[:space:]]*$//'    # Remove trailing space
> ```

[← Previous: grep](05-grep.md) | [Back to Index](index.md) | [Next: awk →](07-awk.md)
