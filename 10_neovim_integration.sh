#!/bin/bash
# ============================================
# 10: NEOVIM INTEGRATION IN MAC TERMINAL
# ============================================
# The ultimate combo: Terminal + Neovim
# This is where it all comes together!
# (Because Neovim + Terminal = Developer Superpower)

# ============================================
# RUNNING NEOVIM FROM TERMINAL (The basics)
# ============================================
# Neovim is a terminal-based editor
# You run it from terminal like any other command!

# Open Neovim
nvim

# Open a file in Neovim
nvim file.txt

# Open multiple files
nvim file1.txt file2.txt file3.txt

# Open Neovim in a directory (like a file manager!)
nvim .

# Open Neovim with specific file and go to line
nvim +42 file.txt

# Open Neovim and search for text
nvim +/"TODO" file.txt

# Open Neovim in split mode
nvim -O file1.txt file2.txt

# ============================================
# TERMINAL INSIDE NEOVIM (The :terminal way)
# ============================================
# Neovim has a built-in terminal!
# Access it with :terminal or :term

# Open terminal in Neovim
# :terminal
# or
# :term

# In terminal mode, you can:
# - Run any bash/zsh command
# - Navigate directories
# - Run git commands
# - Execute scripts
# - Everything you'd do in a normal terminal!

# Exit terminal mode:
# Press Ctrl+\ then Ctrl+N (to go to normal mode)
# Or press i to start typing commands

# ============================================
# RUNNING COMMANDS FROM NEOVIM (The :! way)
# ============================================
# Run commands without leaving Neovim!
# Use :!command to execute commands

# Run a command
# :!git status

# Run command with current file
# :!git add %

# Run command and show output
# :!ls

# Read command output into buffer
# :r !date

# Filter current buffer through command
# :%!sort

# ============================================
# WORKFLOW EXAMPLES (The "real world" way)
# ============================================
# Here are common workflows combining Terminal and Neovim

# Workflow 1: Open project and start editing
# In Terminal:
cd ~/Projects/my-project
nvim .

# Workflow 2: Find and open files
# In Terminal:
find . -name "*.lua" -exec nvim {} \;
# or with xargs:
find . -name "*.lua" | xargs nvim

# Workflow 3: Search and edit
# In Terminal:
find . -name "*.txt" -exec grep -l "TODO" {} \; | xargs nvim

# Workflow 4: Git workflow
# In Terminal:
git status
git add .
git commit -m "Update files"
# Then in Neovim: :terminal
# Inside terminal: git push

# Workflow 5: Quick edit from terminal
# In Terminal:
nvim file.txt
# Make changes, save (:w), quit (:q)
# Back in Terminal, continue working!

# ============================================
# POWER TIPS (The "pro moves" way)
# ============================================
# These will make you a Neovim + Terminal wizard!

# Tip 1: Set Neovim as default editor
export EDITOR="nvim"
export GIT_EDITOR="nvim"

# Tip 2: Create function to open Neovim with current directory
nv() {
    if [ $# -eq 0 ]; then
        nvim .
    else
        nvim "$@"
    fi
}

# Tip 3: Quick edit function
qe() {
    nvim "$1"
}

# Tip 4: Edit config function
nvconfig() {
    nvim ~/.config/nvim/init.lua
}

# Tip 5: Edit and return to terminal
# In Terminal:
nvim file.txt
# Make changes, save, quit
# You're back in Terminal automatically!

# Tip 6: Open Neovim with file explorer
nvim .
# Then press '?' to see netrw help in Neovim!

# ============================================
# NEOVIM TERMINAL MODE TIPS
# ============================================
# When in :terminal mode in Neovim:

# - Press i to start typing commands
# - Press Ctrl+\ then Ctrl+N to exit terminal mode
# - Press Ctrl+C to stop a running command
# - Use :terminal to open in new split
# - Use :vsplit | terminal to open in vertical split
# - All bash/zsh commands work the same!

# ============================================
# THE ULTIMATE WORKFLOW
# ============================================
# 1. Open Terminal
# 2. Navigate to project: cd ~/Projects/my-project
# 3. Open Neovim: nvim .
# 4. Use Neovim's file explorer (netrw) or fuzzy finder
# 5. Edit files
# 6. Use :terminal to run git commands
# 7. Use :!command to run quick commands
# 8. Never leave Neovim!
# 9. Profit!

# ============================================
# FZF INTEGRATION (The "fuzzy finder" way)
# ============================================
# If you have fzf installed, use it with Neovim!

# Find files and open in Neovim
# fzf | xargs nvim

# Or use Neovim's built-in file finder plugins
# (like telescope.nvim - but that's a plugin thing!)

echo ""
echo "Neovim + Terminal = Developer Superpower!"
echo ""
echo "Try these workflows:"
echo "  nvim .                        - Open Neovim in current directory"
echo "  nvim file.txt                 - Open file in Neovim"
echo "  nvim +42 file.txt             - Open file and go to line 42"
echo "  find . -name '*.lua' | xargs nvim - Open all matching files"
echo ""
echo "In Neovim:"
echo "  :terminal                     - Open terminal in Neovim"
echo "  :!git status                 - Run command without leaving Neovim"
echo "  :r !date                     - Read command output into buffer"
echo "  :%!sort                      - Filter buffer through command"


