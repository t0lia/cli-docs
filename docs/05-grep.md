# grep - Global Regular Expression Print

[← Previous: cat](04-cat.md) | [Back to Index](index.md) | [Next: sed →](06-sed.md)

---

## Overview

`grep` searches for patterns in text files using regular expressions. It's one of the most powerful text search tools in Linux.

> [!NOTE]
> **Etymology**: grep comes from the ed command `g/re/p` (globally search for a regular expression and print matching lines)

## Syntax

```bash
grep [OPTIONS] PATTERN [FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|:-----|:------------|:--------|
| `-i` | Case-insensitive search | `grep -i "error" log.txt` |
| `-v` | Invert match (show non-matching) | `grep -v "debug" log.txt` |
| `-r` | Recursive search | `grep -r "TODO" .` |
| `-n` | Show line numbers | `grep -n "error" file.txt` |
| `-c` | Count matches | `grep -c "error" log.txt` |
| `-l` | Show only filenames | `grep -l "pattern" *.txt` |
| `-w` | Match whole words | `grep -w "cat" file.txt` |
| `-A NUM` | Show NUM lines after | `grep -A 3 "error"` |
| `-B NUM` | Show NUM lines before | `grep -B 3 "error"` |
| `-C NUM` | Show NUM lines context | `grep -C 3 "error"` |
| `-E` | Extended regex (egrep) | `grep -E "foo\|bar"` |
| `-o` | Show only matched parts | `grep -o "[0-9]*" file` |

## Common Usage

### Basic Searching

```bash
# Simple search
grep "error" log.txt

# Case-insensitive
grep -i "ERROR" log.txt

# Whole word match
grep -w "cat" animals.txt  # Won't match "category"

# Show line numbers
grep -n "TODO" script.sh

# Multiple files
grep "error" *.log
```

## 🔥 Useful Oneliners

```bash
# Find files containing pattern
grep -rl "searchterm" /path/to/search

# Count occurrences
grep -c "error" log.txt

# Show context around matches
grep -C 3 "exception" app.log

# Multiple patterns (OR)
grep -E "error|warning|critical" log.txt
# or
grep -e "error" -e "warning" -e "critical" log.txt

# Invert match (exclude lines)
grep -v "debug" log.txt

# Case-insensitive with line numbers
grep -in "todo" *.js

# Find files NOT containing pattern
grep -L "copyright" *.c

# Show only matching part
grep -o "\w\+@\w\+\.\w\+" emails.txt  # Extract emails

# Recursive with file type filter
grep -r --include="*.py" "import os"

# Count total matches across files
grep -ro "pattern" . | wc -l

# Find IP addresses
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' access.log

# Extract URLs
grep -Eo 'https?://[^ ]+' file.txt

# Show files with match count
grep -c "error" *.log | grep -v ":0"

# Find duplicate lines
sort file.txt | uniq -d | grep .

# Search in compressed files
zgrep "pattern" file.gz

# Match beginning of line
grep "^Error" log.txt

# Match end of line
grep "failed\.$" log.txt

# Show 5 lines before and 2 after
grep -B 5 -A 2 "critical" log.txt
```

## 🔗 Piping Examples

```bash
# Search in command output
ps aux | grep "python"

# Chain greps (AND condition)
cat log.txt | grep "error" | grep "database"

# Exclude grep itself from ps output
ps aux | grep "python" | grep -v grep

# Count unique IPs
cat access.log | grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq | wc -l

# Find and display
find . -name "*.txt" | xargs grep -l "pattern"

# Complex filtering
cat data.txt | grep "^[A-Z]" | grep -v "TEST" | sort | uniq

# Search with line numbers and context
cat file.txt | grep -n -C 2 "pattern" | less

# Extract and process
grep -o "score=[0-9]*" results.txt | cut -d= -f2 | sort -n

# Multiple file search with formatting
grep -Hn "TODO" **/*.py | column -t -s:
```

## 💡 Pro Tips

> [!TIP]
> Master these regular expression patterns for powerful searching

<details>
<summary><b>Regular Expressions</b></summary>

```bash
# Basic patterns
grep "test" file.txt          # Literal match
grep "^test" file.txt         # Start of line
grep "test$" file.txt         # End of line
grep "t.st" file.txt          # Any single character
grep "te*st" file.txt         # Zero or more 'e'
grep "te\+st" file.txt        # One or more 'e' (BRE)
grep -E "te+st" file.txt      # One or more 'e' (ERE)

# Character classes
grep "[0-9]" file.txt         # Any digit
grep "[a-zA-Z]" file.txt      # Any letter
grep "[^0-9]" file.txt        # Not a digit
grep "\w" file.txt            # Word character
grep "\s" file.txt            # Whitespace

# Extended regex (-E or egrep)
grep -E "foo|bar" file.txt    # OR
grep -E "^(foo|bar)" file.txt # Start with foo or bar
grep -E "colou?r" file.txt    # Optional character
grep -E "file[0-9]{3}" file.txt # Exactly 3 digits

# Word boundaries
grep "\<word\>" file.txt      # Exact word
grep -w "word" file.txt       # Same as above (easier)
```
</details>

<details>
<summary><b>Environment Variables</b></summary>

```bash
# Set default grep options
export GREP_OPTIONS='--color=auto'  # Deprecated in modern grep

# Better way (alias)
alias grep='grep --color=auto'

# Grep colors customization
export GREP_COLORS='ms=01;31:mc=01;31:sl=:cx=:fn=35:ln=32:bn=32:se=36'
```
</details>

<details>
<summary><b>Performance Tips</b></summary>

```bash
# Fast fixed-string search (no regex)
grep -F "literal.string" file.txt
# or
fgrep "literal.string" file.txt

# Limit recursion depth
grep -r --max-depth=2 "pattern" /path

# Stop after N matches
grep -m 10 "pattern" large.log

# Exclude directories from recursive search
grep -r --exclude-dir={node_modules,.git} "pattern" .

# Exclude file patterns
grep -r --exclude="*.min.js" "pattern" .

# Binary file handling
grep -I "pattern" *  # Skip binary files
grep -a "pattern" *  # Treat binary as text
```
</details>

## ⚠️ Common Pitfalls

> [!WARNING]
> Avoid these common mistakes when using grep

<details>
<summary><b>1. Special Characters</b></summary>

```bash
# ❌ Special chars need escaping
grep "file.txt" log.txt  # Matches "fileXtxt" too!

# ✅ Escape the dot
grep "file\.txt" log.txt

# ✅ Or use fixed string
grep -F "file.txt" log.txt
```
</details>

<details>
<summary><b>2. Case Sensitivity</b></summary>

```bash
# ❌ Won't match "Error" or "ERROR"
grep "error" log.txt

# ✅ Case-insensitive
grep -i "error" log.txt
```
</details>

<details>
<summary><b>3. Partial Matches</b></summary>

```bash
# ❌ Matches "cat", "category", "concatenate"
grep "cat" file.txt

# ✅ Match whole word only
grep -w "cat" file.txt
```
</details>

<details>
<summary><b>4. Binary Files</b></summary>

```bash
# ❌ Ugly output with binary files
grep "pattern" *.dat

# ✅ Skip binary files
grep -I "pattern" *

# ✅ Show binary file matches
grep -l "pattern" *
```
</details>

## 🎯 Real-World Examples

### Example 1: Log File Analysis

```bash
# Find errors in last hour
grep "$(date -d '1 hour ago' '+%Y-%m-%d %H')" error.log

# Top 10 error types
grep "ERROR" app.log | cut -d: -f3 | sort | uniq -c | sort -rn | head -10

# Extract failed login attempts
grep "Failed password" /var/log/auth.log | grep -oE "from [0-9.]+" | sort | uniq -c

# Find slow queries (MySQL)
grep "Query_time: [0-9]\{2,\}" mysql.log

# Monitor live logs
tail -f app.log | grep --line-buffered "ERROR"
```

### Example 2: Code Search

```bash
# Find TODO comments
grep -rn "TODO\|FIXME\|HACK" --include="*.{js,py,java}" .

# Find function definitions
grep -rn "^function\s\+\w\+" --include="*.js" .

# Find imports
grep -rn "^import\|^from.*import" --include="*.py" .

# Find API endpoints
grep -rn "@\(GET\|POST\|PUT\|DELETE\)" --include="*.java" .

# Count lines of code (excluding comments)
grep -v "^\s*#\|^\s*$" *.py | wc -l
```

### Example 3: System Administration

```bash
# Find large files in logs
grep -r "ERROR" /var/log | cut -d: -f1 | sort | uniq -c | sort -rn

# Check listening ports
netstat -tuln | grep LISTEN

# Find users with bash shell
grep "/bash$" /etc/passwd

# Check failed SSH attempts
grep "Failed" /var/log/auth.log | grep -oE "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort | uniq -c | sort -rn

# Find world-writable files
find / -perm -002 2>/dev/null | grep -v "/proc\|/sys"
```

### Example 4: Data Extraction

```bash
# Extract email addresses
grep -Eo "\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b" file.txt

# Extract phone numbers
grep -Eo '\(?[0-9]{3}\)?[-. ]?[0-9]{3}[-. ]?[0-9]{4}' contacts.txt

# Extract IPv4 addresses
grep -Eo '([0-9]{1,3}\.){3}[0-9]{1,3}' access.log

# Extract URLs
grep -Eo 'https?://[^ ]+' webpage.html

# Extract MAC addresses
grep -Eo '([0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}' network.txt
```

## 📊 Grep Variants

| Command | Description | Use Case |
|:--------|:------------|:---------|
| `grep` | Basic grep | General searching |
| `egrep` | Extended regex (same as `grep -E`) | Complex patterns |
| `fgrep` | Fixed strings (same as `grep -F`) | Fast literal search |
| `zgrep` | Search gzip files | Compressed logs |
| `bzgrep` | Search bzip2 files | Compressed archives |
| `xzgrep` | Search xz files | Compressed data |
| `rgrep` | Recursive (same as `grep -r`) | Directory trees |

## 🔍 Advanced Usage

### Lookaround Patterns (with PCRE)

```bash
# Positive lookahead
grep -P "foo(?=bar)" file.txt

# Negative lookahead
grep -P "foo(?!bar)" file.txt

# Positive lookbehind
grep -P "(?<=foo)bar" file.txt

# Negative lookbehind
grep -P "(?<!foo)bar" file.txt
```

### Context Control

```bash
# Show function containing pattern
grep -B 20 "pattern" file.c | grep "^function" | tail -1

# Show surrounding context until empty line
grep -A 999 -B 999 "pattern" file.txt | sed '/^$/q'

# Grouped output
grep --group-separator="---" -A 2 "pattern" file.txt
```

### Color and Highlighting

```bash
# Force color output (even when piping)
grep --color=always "pattern" file.txt | less -R

# Multiple color patterns (with ack or ag)
ack --color "pattern1|pattern2"

# Highlight multiple patterns
grep -E --color=always "error|warning|critical" log.txt
```

## 📚 Related Commands

- [sed](06-sed.md) - Stream editor
- [awk](07-awk.md) - Pattern processing
- [find](17-find.md) - File search
- [ag](05-grep.md) - The Silver Searcher (faster grep)
- [rg](05-grep.md) - ripgrep (fastest grep)

## 🎓 Modern Alternatives

> [!CAUTION]
> Consider these modern alternatives for better performance on large codebases

```bash
# ag (The Silver Searcher) - faster grep
ag "pattern" /path

# rg (ripgrep) - even faster
rg "pattern" /path

# ack - grep alternative for code
ack "pattern"

# Features: faster, smarter defaults, colorized output
```

---

> [!IMPORTANT]
> **Quick Reference Card**
> ```bash
> grep "pattern" file           # Basic search
> grep -i "pattern" file        # Case-insensitive
> grep -r "pattern" dir         # Recursive
> grep -v "pattern" file        # Invert
> grep -n "pattern" file        # Line numbers
> grep -c "pattern" file        # Count
> grep -l "pattern" *           # Filenames only
> grep -E "pat1|pat2" file      # Multiple patterns
> grep -A 3 -B 3 "pat" file     # Context
> ```

[← Previous: cat](04-cat.md) | [Back to Index](index.md) | [Next: sed →](06-sed.md)
