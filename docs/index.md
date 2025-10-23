# Linux CLI Tools Reference Guide

> [!NOTE]
> A comprehensive guide to essential Linux command-line tools with examples, oneliners, and best practices.

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/apozdniakov/markdown)](https://github.com/apozdniakov/markdown)

---

## 📚 Table of Contents

### Basic Navigation & File Operations

- **[cd](01-cd.md)** - Change Directory
- **[ls](02-ls.md)** - List Directory Contents
- **[pwd](03-pwd.md)** - Print Working Directory
- **[cat](04-cat.md)** - Concatenate and Display Files

### Text Processing Tools

- **[grep](05-grep.md)** - Global Regular Expression Print
- **[sed](06-sed.md)** - Stream Editor
- **[awk](07-awk.md)** - Pattern Scanning and Processing
- **[cut](08-cut.md)** - Cut Out Selected Portions

### Text Transformation

- **[tr](09-tr.md)** - Translate or Delete Characters
- **[sort](10-sort.md)** - Sort Lines of Text
- **[uniq](11-uniq.md)** - Report or Omit Repeated Lines
- **[head & tail](12-head-tail.md)** - Output File Parts

### System Monitoring

- **[ps](13-ps.md)** - Process Status
- **[top](14-top.md)** - Display System Tasks
- **[df](15-df.md)** - Disk Free Space
- **[du](16-du.md)** - Disk Usage

### Advanced Tools

- **[find](17-find.md)** - Search for Files
- **[xargs](18-xargs.md)** - Build and Execute Commands
- **[jq](19-jq.md)** - JSON Processor
- **[ssh](20-ssh.md)** - Secure Shell

---

## 🚀 Quick Start

> [!TIP]
> Each page includes:
> - ✅ Common use cases with examples
> - 💡 Useful oneliners
> - ⌨️ Most used flags and options
> - 🔗 Piping examples
> - ⚠️ Common pitfalls
> - 🎯 Best practices

## 📖 How to Use This Guide

| Level | Focus Area | Recommended Topics |
|:------|:-----------|:-------------------|
| 🌱 **Beginners** | Basic Navigation | [cd](01-cd.md), [ls](02-ls.md), [cat](04-cat.md) |
| 📝 **Text Processing** | Data Manipulation | [grep](05-grep.md), [sed](06-sed.md), [awk](07-awk.md) |
| 🔧 **System Admin** | System Management | [ps](13-ps.md), [top](14-top.md), [find](17-find.md) |
| 🚀 **DevOps** | Automation & APIs | [ssh](20-ssh.md), [jq](19-jq.md), [xargs](18-xargs.md) |

## 🔥 Popular Oneliners

```bash
# Find and delete all .log files older than 7 days
find /var/log -name "*.log" -mtime +7 -delete

# Monitor real-time log files
tail -f /var/log/syslog | grep ERROR

# Count unique IP addresses in access log
cat access.log | cut -d' ' -f1 | sort | uniq -c | sort -rn

# Find top 10 largest files
du -ah / 2>/dev/null | sort -rh | head -n 10
```

## 💬 Contributing

Found a useful oneliner? Want to add more examples? Contributions are welcome!

## 📝 License

MIT License - feel free to use this guide for learning and reference.

---

**Made with ❤️ for the command-line enthusiasts**

