# pwd - Print Working Directory

[← Previous: ls](02-ls.md) | [Back to Index](index.md) | [Next: cat →](04-cat.md)

---

## Overview

`pwd` (print working directory) displays the absolute path of the current working directory.

> 💡 **Fun Fact**: Like `cd`, `pwd` is often a shell builtin for performance reasons, but also exists as `/bin/pwd`.

## Syntax

```bash
pwd [OPTIONS]
```

## ⌨️ Flags

| Flag | Description |
|------|-------------|
| `-L` | Print logical path (default, follows symlinks) |
| `-P` | Print physical path (resolve all symlinks) |

## Common Usage

### Basic Usage

```bash
# Show current directory
pwd
# Output: /home/username/projects

# Show physical path (without symlinks)
pwd -P

# Show logical path (with symlinks)
pwd -L
```

## 🔥 Useful Oneliners

```bash
# Save current directory to variable
MYDIR=$(pwd)

# Go somewhere, do work, come back
OLDDIR=$(pwd) && cd /tmp && ls && cd "$OLDDIR"

# Copy file to current directory from anywhere
cp /path/to/file.txt $(pwd)

# Create backup with timestamp and current directory name
tar -czf backup-$(basename $(pwd))-$(date +%Y%m%d).tar.gz .

# Print current directory name only (not full path)
basename $(pwd)

# Print parent directory
dirname $(pwd)

# Show current directory in prompt
PS1='[\u@\h \W]\$ '  # \W shows basename of pwd

# Log current directory with timestamp
echo "$(date): $(pwd)" >> ~/directory.log
```

## 🔗 Piping and Combinations

```bash
# Use in find command
find $(pwd) -name "*.txt"

# Navigate and print new location
cd /etc && pwd

# Compare current and previous directory
echo "Current: $(pwd), Previous: $OLDPWD"

# Copy all files from current dir to another location
tar -C $(pwd) -czf /backup/$(basename $(pwd)).tar.gz .

# Get directory depth
pwd | tr -cd '/' | wc -c

# Create a file with the current path as name (safe)
touch "$(pwd | sed 's/\//_/g').txt"
```

## 💡 Pro Tips

### Symbolic Links Behavior

```bash
# Create a symbolic link
mkdir -p ~/projects/myapp
ln -s ~/projects/myapp ~/work

# Navigate using symbolic link
cd ~/work

# Logical path (shows symlink)
pwd -L
# Output: /home/username/work

# Physical path (resolves symlink)
pwd -P
# Output: /home/username/projects/myapp
```

### Using pwd in Scripts

```bash
#!/bin/bash
# Save script location
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Script is running from: $SCRIPT_DIR"
cd "$SCRIPT_DIR"

# Now all paths are relative to script location
./config.sh
```

### Environment Variables

```bash
# $PWD environment variable (updated by shell)
echo $PWD

# $OLDPWD contains previous directory
echo $OLDPWD

# Using these in scripts
echo "I'm in $PWD and came from $OLDPWD"
```

## 🎯 Real-World Examples

### Example 1: Directory Context in Scripts

```bash
#!/bin/bash
# backup.sh - Backup current directory

BACKUP_DIR="/backup"
CURRENT_DIR=$(pwd)
DIR_NAME=$(basename "$CURRENT_DIR")
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

echo "Backing up: $CURRENT_DIR"
tar -czf "$BACKUP_DIR/${DIR_NAME}_${TIMESTAMP}.tar.gz" -C "$CURRENT_DIR" .
echo "Backup saved to: $BACKUP_DIR/${DIR_NAME}_${TIMESTAMP}.tar.gz"
```

### Example 2: Safe File Operations

```bash
# Always use absolute paths for critical operations
WORK_DIR=$(pwd)

# Do some work in temp directory
cd /tmp
# ... operations ...

# Return to original directory
cd "$WORK_DIR"
```

### Example 3: Build Scripts

```bash
#!/bin/bash
# build.sh - Build project from any location

# Remember where we started
START_DIR=$(pwd)

# Go to project root (where script is)
cd "$(dirname "$0")"
PROJECT_ROOT=$(pwd)

echo "Building project at: $PROJECT_ROOT"
make clean
make all

# Return to starting directory
cd "$START_DIR"
echo "Build complete, returned to: $(pwd)"
```

### Example 4: Directory-Based Configuration

```bash
#!/bin/bash
# Load configuration based on current directory

CURRENT=$(pwd)

if [[ "$CURRENT" == *"/production"* ]]; then
    CONFIG="production.conf"
elif [[ "$CURRENT" == *"/staging"* ]]; then
    CONFIG="staging.conf"
else
    CONFIG="development.conf"
fi

echo "Loading $CONFIG based on location: $CURRENT"
source "$CONFIG"
```

## ⚠️ Common Pitfalls

### 1. Deleted Directory

```bash
# Current directory is deleted
cd /tmp/mydir
# ... in another terminal: rm -rf /tmp/mydir

pwd
# Still shows: /tmp/mydir (orphaned)

ls
# Error: cannot open directory

# Fix: navigate elsewhere
cd ~
```

### 2. Symlink Resolution

```bash
# Be careful with -P flag in scripts
cd ~/work  # symlink to ~/projects/myapp

# These give different results
pwd -L  # /home/user/work
pwd -P  # /home/user/projects/myapp

# In scripts, choose based on need
```

### 3. Spaces in Directory Names

```bash
cd "/home/user/My Documents"
pwd
# /home/user/My Documents

# Always quote when using in variables
CURRENT_DIR="$(pwd)"
cd "$CURRENT_DIR"  # ✅ Correct
cd $CURRENT_DIR    # ❌ Fails with spaces
```

## 📊 Comparison: pwd vs $PWD vs OLDPWD

| Command | Type | Description | Updates |
|---------|------|-------------|---------|
| `pwd` | Command | Reads actual location | On demand |
| `$PWD` | Variable | Current directory | On `cd` |
| `$OLDPWD` | Variable | Previous directory | On `cd` |
| `pwd -P` | Command | Physical path | On demand |

### Example Comparison

```bash
# Setup
cd ~
mkdir -p projects/app
ln -s ~/projects/app ~/myapp
cd ~/myapp

# Compare outputs
pwd          # /home/user/myapp
pwd -L       # /home/user/myapp
pwd -P       # /home/user/projects/app
echo $PWD    # /home/user/myapp
echo $OLDPWD # /home/user
```

## 🔍 Advanced Usage

### Getting Parent Directories

```bash
# Current directory basename
basename $(pwd)

# Parent directory
dirname $(pwd)

# Parent directory basename
basename $(dirname $(pwd))

# Two levels up
dirname $(dirname $(pwd))

# All parent directories
pwd | tr '/' '\n' | tail -n +2
```

### Directory Stack Operations

```bash
# Show directory stack
dirs -v

# Current directory is always first
dirs | cut -d' ' -f1  # Same as pwd

# Loop through directory stack
for dir in $(dirs -l -p); do
    echo "Stack contains: $dir"
done
```

### Testing Directory Context

```bash
# Check if in home directory
if [[ $(pwd) == $HOME ]]; then
    echo "You are home!"
fi

# Check if in git repository
if [[ $(pwd) == $(git rev-parse --show-toplevel 2>/dev/null) ]]; then
    echo "At git repository root"
fi

# Check directory depth
DEPTH=$(pwd | tr -cd '/' | wc -c)
echo "Current depth: $DEPTH levels from root"
```

## 📚 Related Commands

- [cd](01-cd.md) - Change directory
- [ls](02-ls.md) - List directory contents
- [basename](03-pwd.md#getting-parent-directories) - Strip directory path
- [dirname](03-pwd.md#getting-parent-directories) - Extract directory path
- [realpath](03-pwd.md) - Print resolved absolute path

## 🎓 Shell Integration

### Bash Prompt with pwd

```bash
# Add to ~/.bashrc

# Show full path
PS1='\u@\h:\w\$ '

# Show only current directory name
PS1='\u@\h:\W\$ '

# Show colored path
PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\$ '

# Show git branch and path
parse_git_branch() {
    git branch 2>/dev/null | grep '^*' | colrm 1 2
}
PS1='\w $(parse_git_branch)\$ '
```

### Zsh Prompt with pwd

```bash
# Add to ~/.zshrc

# Simple path
PROMPT='%~ %# '

# Path with colors
PROMPT='%F{green}%n@%m%f:%F{blue}%~%f%# '

# With git integration (using oh-my-zsh)
PROMPT='%{$fg[cyan]%}%~%{$reset_color%} $(git_prompt_info)'
```

---

> **Quick Reference Card**
> ```bash
> pwd              # Show current directory
> pwd -P           # Show physical path
> echo $PWD        # Current directory variable
> echo $OLDPWD     # Previous directory
> basename $(pwd)  # Current directory name
> dirname $(pwd)   # Parent directory
> ```

[← Previous: ls](02-ls.md) | [Back to Index](index.md) | [Next: cat →](04-cat.md)
