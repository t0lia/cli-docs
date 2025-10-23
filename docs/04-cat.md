# cat - Concatenate and Display Files

[← Previous: pwd](03-pwd.md) | [Back to Index](index.md) | [Next: grep →](05-grep.md)

---

## Overview

`cat` (concatenate) reads files sequentially and writes them to standard output. Despite its name suggesting concatenation, it's most commonly used to display file contents.

## Syntax

```bash
cat [OPTIONS] [FILE...]
```

## ⌨️ Most Used Flags

| Flag | Description | Example |
|------|-------------|---------|
| `-n` | Number all output lines | `cat -n file.txt` |
| `-b` | Number non-empty lines | `cat -b file.txt` |
| `-s` | Squeeze blank lines | `cat -s file.txt` |
| `-E` | Show $ at end of lines | `cat -E file.txt` |
| `-T` | Show tabs as ^I | `cat -T file.txt` |
| `-A` | Show all non-printing chars | `cat -A file.txt` |
| `-v` | Show non-printing chars | `cat -v file.txt` |

## Common Usage

### Viewing Files

```bash
# Display single file
cat file.txt

# Display multiple files
cat file1.txt file2.txt file3.txt

# Display with line numbers
cat -n script.sh

# Display with line numbers (skip blank lines)
cat -b document.txt
```

### Concatenating Files

```bash
# Combine multiple files into one
cat file1.txt file2.txt > combined.txt

# Append to existing file
cat new.txt >> existing.txt

# Combine with stdin
cat header.txt - footer.txt < body.txt > complete.txt
```

## 🔥 Useful Oneliners

```bash
# Create a new file (Ctrl+D to finish)
cat > newfile.txt

# Quick multi-line file creation
cat > config.txt << EOF
server=localhost
port=8080
debug=true
EOF

# Display file with visible line endings
cat -E file.txt

# Show tabs and line endings
cat -TE file.txt

# Number non-blank lines
cat -b log.txt

# Squeeze multiple blank lines into one
cat -s document.txt

# Display multiple files with filename headers
for file in *.txt; do echo "=== $file ==="; cat "$file"; echo; done

# Copy file content to clipboard (macOS)
cat file.txt | pbcopy

# Copy file content to clipboard (Linux with xclip)
cat file.txt | xclip -selection clipboard

# Display file in reverse order (with tac)
tac file.txt  # 'cat' spelled backwards!

# Show file with line numbers and page
cat -n file.txt | less

# Merge CSV files (skip headers after first)
cat file1.csv <(tail -n +2 file2.csv) <(tail -n +2 file3.csv) > merged.csv
```

## 🔗 Piping Examples

```bash
# Count lines
cat file.txt | wc -l

# Search in file
cat file.txt | grep "pattern"

# Sort file contents
cat file.txt | sort

# Remove duplicates
cat file.txt | sort | uniq

# Display and process
cat access.log | grep ERROR | wc -l

# Chain multiple operations
cat data.txt | tr '[:lower:]' '[:upper:]' | sort | uniq -c

# Display multiple files and search
cat *.log | grep "ERROR" | less

# Concatenate and compress
cat file1 file2 file3 | gzip > archive.gz

# Compare two files side by side
diff <(cat file1.txt) <(cat file2.txt)

# Extract specific columns
cat data.csv | cut -d',' -f1,3
```

## 💡 Pro Tips

### Creating Files with Here Documents

```bash
# Basic heredoc
cat > script.sh << 'EOF'
#!/bin/bash
echo "Hello World"
EOF

# Heredoc with variable expansion
NAME="John"
cat > greeting.txt << EOF
Hello, $NAME!
Welcome to $(hostname)
EOF

# Heredoc without variable expansion (quoted delimiter)
cat > template.txt << 'EOF'
Hello, $NAME!  # This will be literal
EOF

# Append with heredoc
cat >> log.txt << EOF
[$(date)] New entry
EOF
```

### Reading from stdin

```bash
# Read from pipe
echo "test" | cat

# Combine stdin with files
cat file1.txt - file2.txt < stdin.txt

# Interactive input (Ctrl+D to end)
cat > notes.txt
# Type your content
# Press Ctrl+D when done
```

### Special Uses

```bash
# Create empty file (though 'touch' is better)
cat /dev/null > empty.txt

# Display binary file (not recommended, use hexdump instead)
cat binary.bin  # ⚠️ May mess up terminal

# Fix terminal after binary display
reset
# or
stty sane

# Zero out a file
cat /dev/null > file.txt

# Create file with single line
echo "content" | cat > file.txt
```

## ⚠️ Common Pitfalls

### 1. Useless Use of cat (UUOC)

```bash
# ❌ Inefficient (spawns extra process)
cat file.txt | grep "pattern"

# ✅ Better
grep "pattern" file.txt

# ❌ Inefficient
cat file.txt | wc -l

# ✅ Better
wc -l < file.txt

# ❌ Inefficient
cat file.txt | head -n 10

# ✅ Better
head -n 10 file.txt
```

However, `cat` is fine when:
```bash
# Combining multiple files
cat file1 file2 | grep "pattern"

# Reading from stdin
echo "data" | cat
```

### 2. Binary Files

```bash
# ❌ Don't cat binary files
cat image.png  # Will corrupt terminal

# ✅ Use appropriate tools
hexdump -C image.png
xxd image.png
```

### 3. Large Files

```bash
# ❌ Slow and memory-intensive
cat huge.log

# ✅ Use pagination
less huge.log
more huge.log

# ✅ View specific parts
head huge.log
tail huge.log
```

### 4. File Overwrite

```bash
# ❌ DANGER: This will empty the file!
cat file.txt > file.txt

# ✅ Use temporary file
cat file.txt > temp.txt && mv temp.txt file.txt

# ✅ Or use in-place editing tools
sed -i 's/old/new/g' file.txt
```

## 🎯 Real-World Examples

### Example 1: Log File Analysis

```bash
# Display last 100 lines of multiple logs
cat /var/log/app/*.log | tail -n 100

# Find errors in logs
cat *.log | grep -i error | sort | uniq -c | sort -rn

# Merge and timestamp logs
cat app1.log app2.log | sort -t' ' -k1,2

# Count errors per log file
for log in *.log; do
    echo "$log: $(cat "$log" | grep -c ERROR)"
done
```

### Example 2: Configuration Management

```bash
# Combine config files
cat base.conf > app.conf
cat dev.conf >> app.conf

# Create config with variables
cat > .env << EOF
DATABASE_URL=postgres://localhost/mydb
API_KEY=${API_KEY}
DEBUG=true
EOF

# Merge configs with comments
cat > final.conf << 'MARKER'
# Base configuration
$(cat base.conf)

# Additional settings
$(cat extra.conf)
MARKER
```

### Example 3: Quick Documentation

```bash
# Create README
cat > index.md << 'EOF'
# My Project

## Installation
\`\`\`bash
npm install
\`\`\`

## Usage
\`\`\`bash
npm start
\`\`\`
EOF

# Append to documentation
cat >> CHANGELOG.md << EOF

## [1.0.1] - $(date +%Y-%m-%d)
- Fixed bug in authentication
- Updated dependencies
EOF
```

### Example 4: Data Processing

```bash
# Combine CSV files
cat header.csv > combined.csv
cat data1.csv data2.csv >> combined.csv

# Create data file from template
cat > data.json << EOF
{
  "timestamp": "$(date -Iseconds)",
  "hostname": "$(hostname)",
  "user": "$USER"
}
EOF

# Merge and process data
cat data*.txt | sort | uniq > unique_data.txt
```

## 📊 Comparison with Similar Commands

| Command | Use Case | Example |
|---------|----------|---------|
| `cat` | Display entire file | `cat file.txt` |
| `less` | Page through file | `less file.txt` |
| `more` | Simple paging | `more file.txt` |
| `head` | First N lines | `head -n 10 file.txt` |
| `tail` | Last N lines | `tail -n 10 file.txt` |
| `tac` | Reverse order | `tac file.txt` |

## 🔍 Advanced Usage

### Show Non-Printing Characters

```bash
# Show all special characters
cat -A file.txt
# $ = end of line
# ^I = tab
# ^M = carriage return

# Show only line endings
cat -E file.txt

# Show only tabs
cat -T file.txt

# Useful for debugging file formats
cat -A windows_file.txt  # Shows ^M^J (Windows line endings)
```

### Multiple File Operations

```bash
# Concatenate numbered
for i in {1..5}; do echo "=== File $i ==="; cat "file${i}.txt"; done

# Process each file
cat file1.txt file2.txt | while IFS= read -r line; do
    echo "Processing: $line"
done

# Combine with different separators
cat file1.txt <(echo "---") file2.txt <(echo "---") file3.txt
```

### Performance Considerations

```bash
# Fast file copy
cat source > destination

# Slower than cp for large files
cp source destination  # ✅ Faster

# But cat is useful for transformations
cat source | process | > destination
```

## 📚 Related Commands

- [grep](05-grep.md) - Search file contents
- [head & tail](12-head-tail.md) - View file parts
- [less/more](12-head-tail.md) - Page through files
- [tac](04-cat.md) - Reverse cat
- [wc](04-cat.md) - Count lines, words, characters

## 🎓 Related Tools

```bash
# tac - reverse cat
tac file.txt

# bat - cat with syntax highlighting (modern alternative)
bat file.txt

# nl - number lines (alternative to cat -n)
nl file.txt

# zcat - cat for compressed files
zcat file.gz

# bzcat - cat for bzip2 files
bzcat file.bz2

# xzcat - cat for xz files
xzcat file.xz
```

---

> **Quick Reference Card**
> ```bash
> cat file.txt              # Display file
> cat -n file.txt           # With line numbers
> cat file1 file2 > out     # Concatenate
> cat > file.txt            # Create file
> cat >> file.txt           # Append to file
> cat -A file.txt           # Show all characters
> cat << EOF > file         # Here document
> tac file.txt              # Reverse display
> ```

[← Previous: pwd](03-pwd.md) | [Back to Index](index.md) | [Next: grep →](05-grep.md)
