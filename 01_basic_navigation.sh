#!/bin/bash
# ============================================
# 01: BASIC NAVIGATION IN MAC TERMINAL
# ============================================
# Navigation is the foundation of terminal mastery
# These commands help you move around your file system
# Think of it as GPS for your computer (but less polite)

# ============================================
# GET CURRENT LOCATION (Where am I?)
# ============================================
# pwd shows your current directory (print working directory)
# This is like asking "where am I?" and actually getting an answer!

pwd
# Output: /Users/yourname/Documents (or wherever you are)

# ============================================
# LIST FILES AND DIRECTORIES (What's here?)
# ============================================
# ls lists files and folders in current directory
# It's short for "list" (because typing is hard)

# List files and folders
ls

# List with details (long format)
ls -l

# List all files (including hidden ones - those starting with .)
ls -a

# List with details and hidden files
ls -la

# List only directories
ls -d */

# List files with human-readable sizes
ls -lh

# List files sorted by size
ls -lhS

# List files sorted by modification time
ls -lt

# ============================================
# CHANGE DIRECTORY (Moving around)
# ============================================
# cd changes your current directory
# It's short for "change directory" (because typing is REALLY hard)

# Go to a specific folder
cd /Users/yourname/Documents

# Go to home directory
cd ~
# or just
cd

# Go to home directory with tilde
cd ~/Documents

# Go up one directory (parent folder)
cd ..

# Go up multiple directories
cd ../../
# or
cd ../../..

# Go to previous directory (like browser back button)
cd -

# Go to root directory
cd /

# ============================================
# NEOVIM TIP
# ============================================
# In Neovim, you can use :terminal to open a terminal
# Then navigate and run commands without leaving your editor!
# 
# Try: :terminal
# Then type: cd ~/Documents
# Then type: ls
# 
# Press Ctrl+\ then Ctrl+N to exit terminal mode and go back to normal mode
# (Or just press i to start typing in terminal mode)

echo ""
echo "Try these commands:"
echo "  pwd              - See where you are"
echo "  ls               - List files in current directory"
echo "  ls -la           - List all files with details"
echo "  cd ~             - Go to home directory"
echo "  cd ..            - Go up one directory"
echo "  cd -             - Go to previous directory"


