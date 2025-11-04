#!/bin/bash
# ============================================
# 09: ALIASES IN MAC TERMINAL
# ============================================
# Shortcuts for commands (because typing is hard)
# Aliases are like nicknames for your commands
# (Because typing long commands every time is annoying!)

# ============================================
# VIEW ALIASES (The "what shortcuts exist?" way)
# ============================================
# alias shows all aliases
# This is like seeing all the shortcuts you have!

# List all aliases
alias

# Check if a command is an alias
alias ls

# ============================================
# CREATE ALIASES (The "make shortcuts" way)
# ============================================
# alias creates new aliases
# Format: alias name='command'

# Create a simple alias
alias ll='ls -la'

# Now you can use:
ll

# Create alias with parameters (use functions instead!)
# Aliases can't have parameters, so use functions!

# Remove an alias
unalias ll

# ============================================
# FUNCTIONS (The "better aliases" way)
# ============================================
# Functions are better than aliases because they can have parameters
# This is the real power move!

# Simple function
say_hello() {
    echo "Hello, World!"
}

# Call the function
say_hello

# Function with parameters
open_nvim() {
    nvim "$1"
}

# Call with parameter
open_nvim "file.txt"

# Function with multiple parameters
copy_file() {
    cp "$1" "$2"
}

# Function with default parameter
edit_file() {
    local file="${1:-.}"
    nvim "$file"
}

# Call with or without parameter
edit_file
edit_file "file.txt"

# ============================================
# COMMON ALIASES (The "everyone uses these" way)
# ============================================
# These are common aliases people use!

# Better ls
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

# Better cd
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Better grep
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Safety first (ask before deleting!)
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# ============================================
# NEOVIM-SPECIFIC ALIASES (The "pro moves" way)
# ============================================
# Aliases for Neovim workflows!

# Short alias for Neovim
alias nv='nvim'

# Open Neovim in current directory
alias nvdot='nvim .'

# Open Neovim config
alias nvconfig='nvim ~/.config/nvim/init.lua'

# Quick edit
alias qe='nvim'

# ============================================
# SAVING ALIASES (The "make them permanent" way)
# ============================================
# Add aliases to your shell config file!

# For zsh (Mac default):
# Add to ~/.zshrc
# echo 'alias ll="ls -la"' >> ~/.zshrc

# For bash:
# Add to ~/.bashrc or ~/.bash_profile
# echo 'alias ll="ls -la"' >> ~/.bashrc

# Edit config file:
# nvim ~/.zshrc
# or
# nvim ~/.bashrc

# Reload config after editing:
# source ~/.zshrc
# or
# source ~/.bashrc

# ============================================
# NEOVIM TIP
# ============================================
# Aliases and functions are AMAZING for Neovim workflows!
#
# Create shortcuts for common Neovim operations:
#   alias nv='nvim'
#   alias nvdot='nvim .'
#   alias nvconfig='nvim ~/.config/nvim/init.lua'
#
# Or create functions for common workflows:
#   edit_project() {
#       local project="$1"
#       cd "$HOME/Projects/$project"
#       nvim .
#   }
#
# Add these to your ~/.zshrc or ~/.bashrc:
#   nvim ~/.zshrc
#   (add your aliases and functions)
#   source ~/.zshrc
#
# Then they'll be available every time you open a terminal!
#
# Pro tip: Create a function for Neovim with common options:
#   nv() {
#       if [ $# -eq 0 ]; then
#           nvim .
#       else
#           nvim "$@"
#       fi
#   }

echo ""
echo "Try these commands:"
echo "  alias                        - List all aliases"
echo "  alias ll='ls -la'           - Create alias (session only)"
echo "  nvim ~/.zshrc               - Edit zsh config (add aliases here!)"
echo "  source ~/.zshrc             - Reload config after editing"
echo "  nv() { nvim \"\$@\"; }        - Create function (better than alias!)"


