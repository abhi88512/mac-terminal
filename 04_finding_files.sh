#!/bin/bash
# ============================================
# 04: FINDING FILES IN MAC TERMINAL
# ============================================
# Locating files when you forget where you put them
# Because losing files is a developer's worst nightmare
# (And it happens more than we'd like to admit)

# ============================================
# FIND FILES BY NAME (The find way)
# ============================================
# find searches for files and directories
# This is like Spotlight, but for terminal nerds!

# Find all .txt files in current directory
find . -name "*.txt"

# Find all .txt files recursively (in current and subdirectories)
find . -type f -name "*.txt"

# Find files by exact name
find . -name "readme.txt"

# Find files containing "test" in name
find . -name "*test*"

# Find files by name (case-insensitive)
find . -iname "readme.txt"

# Find only directories
find . -type d -name "myfolder"

# Find only files (not directories)
find . -type f -name "*.txt"

# ============================================
# FIND FILES BY SIZE (The organizer way)
# ============================================
# Sometimes you need to find large files (to clean up space!)

# Find files larger than 1MB
find . -type f -size +1M

# Find files larger than 100MB
find . -type f -size +100M

# Find empty files
find . -type f -empty

# Find files smaller than 1KB
find . -type f -size -1k

# ============================================
# FIND FILES BY MODIFICATION TIME (The recent way)
# ============================================
# Find files modified recently

# Find files modified in last 7 days
find . -type f -mtime -7

# Find files modified more than 30 days ago
find . -type f -mtime +30

# Find files modified in last 24 hours
find . -type f -mtime -1

# ============================================
# FIND FILES BY CONTENT (The grep way)
# ============================================
# Combine find with grep to search inside files!

# Find files containing "TODO" text
find . -type f -name "*.txt" -exec grep -l "TODO" {} \;

# Find files containing "error" (case-insensitive)
find . -type f -exec grep -l -i "error" {} \;

# ============================================
# LOCATE (The fast way - if available)
# ============================================
# locate is faster than find (uses a database)
# But you need to update the database first!

# Update locate database (may need sudo)
# sudo updatedb

# Find files with locate (fast!)
# locate readme.txt

# ============================================
# NEOVIM TIP
# ============================================
# Finding files is super useful in Neovim workflow!
#
# Use :terminal to search for files:
#   find . -name "*.lua"              - Find all Lua files
#   find . -name "config.*"           - Find config files
#   find . -type f -name "*.txt"      - Find only .txt files
#
# Or use :!command to run search:
#   :!find . -name "*.md"
#
# Even better: Use Neovim's built-in file finder with fzf or telescope!
# But terminal commands are great for quick searches when you need them.
#
# Pro tip: Find files, then open them in Neovim:
#   find . -name "*.txt" -exec nvim {} \;
#
# Or use xargs:
#   find . -name "*.lua" | xargs nvim

echo ""
echo "Try these commands:"
echo "  find . -name '*.txt'              - Find all .txt files"
echo "  find . -type f -name 'readme.*'   - Find files by name"
echo "  find . -type f -size +1M          - Find files larger than 1MB"
echo "  find . -type f -empty             - Find empty files"
echo "  find . -type f -mtime -7          - Find files modified in last 7 days"
echo "  find . -type f -exec grep -l 'TODO' {} \; - Find files containing text"


