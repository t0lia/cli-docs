# MkDocs Material Setup Guide

This guide will walk you through setting up MkDocs with Material theme for your documentation from scratch.

## Prerequisites

- Python 3.8 or higher
- pip (Python package installer)
- Git (optional, for version control and GitHub Pages deployment)

## Step 1: Create Project Directory

```bash
# Create your project directory
mkdir my-documentation
cd my-documentation
```

## Step 2: Set Up Python Virtual Environment

```bash
# Create virtual environment
python3 -m venv venv

# Activate virtual environment
# On macOS/Linux:
source venv/bin/activate

# On Windows:
# venv\Scripts\activate
```

## Step 3: Install MkDocs and Material Theme

```bash
# Install MkDocs, Material theme, and useful plugins
pip install mkdocs mkdocs-material mkdocs-callouts

# Verify installation
mkdocs --version
```

**What's included:**
- `mkdocs` - Core MkDocs package
- `mkdocs-material` - Material theme
- `mkdocs-callouts` - Enables GitHub-style callouts (> [!NOTE], > [!WARNING], etc.)

## Step 4: Initialize MkDocs Project

### Option A: Start from Scratch

```bash
# Create a new MkDocs project
mkdocs new .

# This creates:
# - docs/index.md
# - mkdocs.yml
```

### Option B: Use Existing Markdown Files

```bash
# Create docs directory
mkdir docs

# Move your existing markdown files to docs/
mv *.md docs/

# Rename your main index.md to index.md (this will be the homepage)
mv docs/index.md docs/index.md
```

## Step 5: Configure mkdocs.yml

Create or edit `mkdocs.yml` in your project root:

```yaml
site_name: Your Site Name
site_description: Your site description
site_author: Your Name

theme:
  name: material
  palette:
    # Palette toggle for light mode
    - scheme: default
      primary: indigo
      accent: indigo
      toggle:
        icon: material/brightness-7
        name: Switch to dark mode
    # Palette toggle for dark mode
    - scheme: slate
      primary: indigo
      accent: indigo
      toggle:
        icon: material/brightness-4
        name: Switch to light mode
  features:
    - navigation.tabs
    - navigation.sections
    - navigation.top
    - navigation.tracking
    - search.suggest
    - search.highlight
    - content.code.copy
    - content.code.annotate

markdown_extensions:
  - pymdownx.highlight:
      anchor_linenums: true
      line_spans: __span
      pygments_lang_class: true
  - pymdownx.inlinehilite
  - pymdownx.snippets
  - pymdownx.superfences
  - admonition
  - pymdownx.details
  - pymdownx.tabbed:
      alternate_style: true
  - attr_list
  - md_in_html
  - tables

nav:
  - Home: index.md
  - Getting Started: getting-started.md
  - User Guide:
      - Installation: user-guide/installation.md
      - Configuration: user-guide/configuration.md

plugins:
  - callouts
  - search

extra:
  social:
    - icon: fontawesome/brands/github
      link: https://github.com/yourusername/yourrepo
```

## Step 6: Test Your Setup

```bash
# Make sure virtual environment is activated
source venv/bin/activate

# Build the documentation
mkdocs build

# Start development server with live reload
mkdocs serve
```

Visit `http://127.0.0.1:8000` in your browser to see your documentation.

## Step 7: Customize Your Configuration

### Theme Colors

Available primary colors: red, pink, purple, deep purple, indigo, blue, light blue, cyan, teal, green, light green, lime, yellow, amber, orange, deep orange

```yaml
theme:
  palette:
    primary: teal
    accent: lime
```

### Navigation Structure

Organize your navigation based on your content:

```yaml
nav:
  - Home: index.md
  - Section 1:
      - Topic A: section1/topic-a.md
      - Topic B: section1/topic-b.md
  - Section 2:
      - Topic C: section2/topic-c.md
```

### Additional Features

Enable more Material features:

```yaml
theme:
  features:
    - navigation.instant      # Instant loading
    - navigation.expand       # Expand navigation by default
    - navigation.indexes      # Section index pages
    - toc.integrate           # Integrate table of contents
    - header.autohide         # Auto-hide header
```

### GitHub-Style Callouts

The `mkdocs-callouts` plugin enables GitHub-flavored callouts in your markdown:

**Supported callout types:**

```markdown
> [!NOTE]
> Useful information that users should know, even when skimming content.

> [!TIP]
> Helpful advice for doing things better or more easily.

> [!IMPORTANT]
> Key information users need to know to achieve their goal.

> [!WARNING]
> Urgent info that needs immediate user attention to avoid problems.

> [!CAUTION]
> Advises about risks or negative outcomes of certain actions.
```

**Rendered as Material admonitions:**

These callouts are automatically converted to beautifully styled admonition blocks in Material theme, with appropriate colors and icons for each type.

**Additional callout types:**
- `[!INFO]` - Information callout
- `[!SUCCESS]` - Success/check callout
- `[!QUESTION]` - Question/help callout
- `[!FAILURE]` - Failure/error callout
- `[!DANGER]` - Danger callout
- `[!BUG]` - Bug callout
- `[!EXAMPLE]` - Example callout
- `[!QUOTE]` - Quote callout

## Step 8: Build and Deploy

### Build Static Site

```bash
# Build production-ready site
mkdocs build

# Output will be in the 'site/' directory
```

### Deploy to GitHub Pages

```bash
# Initialize git repository (if not already)
git init
git add .
git commit -m "Initial commit"

# Create repository on GitHub and add remote
git remote add origin https://github.com/yourusername/yourrepo.git
git push -u origin main

# Deploy to GitHub Pages
mkdocs gh-deploy
```

This will build your site and push it to the `gh-pages` branch.

### Deploy to Other Platforms

- **Netlify/Vercel**: Build command: `mkdocs build`, Publish directory: `site`
- **GitLab Pages**: Use `.gitlab-ci.yml` with MkDocs
- **Custom Server**: Copy contents of `site/` directory to your web server

## Step 9: Workflow for Daily Use

```bash
# 1. Activate virtual environment
source venv/bin/activate

# 2. Start development server
mkdocs serve

# 3. Edit your markdown files in docs/
# Changes will auto-reload in browser

# 4. When done, build the site
mkdocs build

# 5. Deploy (if using GitHub Pages)
mkdocs gh-deploy
```

## Common Commands Reference

```bash
# Create new project
mkdocs new [dir-name]

# Start development server
mkdocs serve

# Build the site
mkdocs build

# Deploy to GitHub Pages
mkdocs gh-deploy

# Show help
mkdocs --help

# Show version
mkdocs --version
```

## Project Structure

```
my-documentation/
├── venv/                   # Virtual environment (don't commit)
├── docs/                   # Your markdown files
│   ├── index.md           # Homepage
│   ├── page1.md
│   └── section/
│       └── page2.md
├── site/                   # Built site (don't commit)
├── mkdocs.yml             # Configuration file
├── .gitignore             # Git ignore file
└── requirements.txt       # Python dependencies (optional)
```

## Recommended .gitignore

Create `.gitignore` in your project root:

```gitignore
# Python
venv/
__pycache__/
*.py[cod]
*$py.class

# MkDocs
site/

# IDEs
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db
```

## Optional: Create requirements.txt

For reproducible builds:

```bash
# Generate requirements file
pip freeze > requirements.txt

# On another machine, install from requirements:
pip install -r requirements.txt
```

## Troubleshooting

### Virtual Environment Not Activating

**macOS/Linux:**
```bash
source venv/bin/activate
```

**Windows:**
```bash
venv\Scripts\activate
```

### Permission Denied During pip Install

Use virtual environment instead of system-wide installation, or on macOS:
```bash
pip install --user mkdocs mkdocs-material
```

### Port 8000 Already in Use

```bash
# Use different port
mkdocs serve -a 127.0.0.1:8001
```

### Build Warnings About Links

Update internal links in your markdown files from `index.md` to `index.md` or use proper relative paths.

## Resources

- [MkDocs Official Documentation](https://www.mkdocs.org/)
- [Material for MkDocs Documentation](https://squidfunk.github.io/mkdocs-material/)
- [Material Theme Customization](https://squidfunk.github.io/mkdocs-material/customization/)
- [Markdown Extensions](https://squidfunk.github.io/mkdocs-material/setup/extensions/)

## Running Documentation Server on Startup (macOS)

To automatically start your MkDocs server when you log in to macOS, you can create a LaunchAgent.

### Step 1: Create LaunchAgent Configuration

Create a plist file at `~/Library/LaunchAgents/com.user.mkdocs.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.mkdocs</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>-c</string>
        <string>source /Users/YOUR_USERNAME/path/to/your-project/venv/bin/activate && mkdocs serve -a 127.0.0.1:8000</string>
    </array>
    <key>WorkingDirectory</key>
    <string>/Users/YOUR_USERNAME/path/to/your-project</string>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/mkdocs.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/mkdocs.error.log</string>
</dict>
</plist>
```

> [!IMPORTANT]
> Replace `YOUR_USERNAME` and `path/to/your-project` with your actual username and project path.
> For example: `/Users/john/Documents/my-documentation`

### Step 2: Load the LaunchAgent

```bash
# Load the LaunchAgent (starts immediately and on future logins)
launchctl load ~/Library/LaunchAgents/com.user.mkdocs.plist

# Start the service now
launchctl start com.user.mkdocs
```

### Step 3: Verify It's Running

```bash
# Check if the service is running
launchctl list | grep mkdocs

# View the logs
tail -f /tmp/mkdocs.log

# Test by opening in browser
open http://127.0.0.1:8000
```

### Managing the Service

```bash
# Stop the service
launchctl stop com.user.mkdocs

# Unload the service (removes from startup)
launchctl unload ~/Library/LaunchAgents/com.user.mkdocs.plist

# Reload after making changes to plist
launchctl unload ~/Library/LaunchAgents/com.user.mkdocs.plist
launchctl load ~/Library/LaunchAgents/com.user.mkdocs.plist
```

### Alternative: Quick Shell Script Method

If you prefer a simpler approach without LaunchAgent, create a shell script:

**1. Create startup script** (`start-docs.sh`):

```bash
#!/bin/bash
cd /Users/YOUR_USERNAME/path/to/your-project
source venv/bin/activate
mkdocs serve -a 127.0.0.1:8000 &
```

**2. Make it executable:**

```bash
chmod +x start-docs.sh
```

**3. Add to Login Items:**

- Open **System Preferences** → **Users & Groups**
- Click your username
- Go to **Login Items** tab
- Click **+** and add your `start-docs.sh` script

> [!NOTE]
> The LaunchAgent method is more robust and provides better logging and process management.
> The shell script method is simpler but less reliable.

### Troubleshooting

**Service won't start:**
- Check logs: `cat /tmp/mkdocs.error.log`
- Verify paths in plist file are absolute and correct
- Ensure virtual environment exists and has mkdocs installed

**Port already in use:**
- Change port in plist file: `-a 127.0.0.1:8001`
- Find what's using port 8000: `lsof -i :8000`

**Changes not taking effect:**
- Unload and reload the LaunchAgent after editing plist
- Check plist syntax: `plutil -lint ~/Library/LaunchAgents/com.user.mkdocs.plist`

## Next Steps

1. Customize your theme colors and features
2. Add more content to your documentation
3. Set up automated deployment with GitHub Actions
4. Add custom CSS/JavaScript if needed
5. Configure plugins (social cards, blog, etc.)

---

**Happy documenting!** 📚
