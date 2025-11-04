#!/bin/bash
# ============================================
# 05: GIT COMMANDS IN MAC TERMINAL
# ============================================
# Version control is your safety net
# Git is how you save your work without losing everything
# (Because we've all been there - losing code is NOT fun)

# ============================================
# CHECK STATUS (The "what's going on?" way)
# ============================================
# git status shows what files have changed
# This is your "what did I break?" command

# Check repository status
git status

# Short status (one line per file)
git status -s

# Check status of specific file
git status filename.txt

# ============================================
# STAGE AND COMMIT (The "save my work" way)
# ============================================
# git add stages files for commit
# git commit saves your changes
# Together they're like Ctrl+S, but better!

# Stage a specific file
git add filename.txt

# Stage all changed files
git add .

# Stage all files (including deleted ones)
git add -A

# Commit with message
git commit -m "Add new feature"

# Stage and commit in one go (for small changes)
git commit -am "Quick fix"

# ============================================
# PUSH AND PULL (The "share with world" way)
# ============================================
# git push uploads your changes
# git pull downloads changes from remote
# This is how you share code (or sync with yourself)

# Push to remote repository
git push

# Push to specific branch
git push origin main

# Pull latest changes
git pull

# Pull from specific branch
git pull origin main

# Fetch changes without merging (safer!)
git fetch

# Merge fetched changes
git merge origin/main

# ============================================
# VIEW HISTORY (The "what did I do?" way)
# ============================================
# Sometimes you need to see what happened

# View commit history
git log

# View short commit history
git log --oneline

# View last 5 commits
git log -5

# View changes in a file
git diff filename.txt

# View staged changes
git diff --staged

# View commit details
git show

# ============================================
# BRANCHING (The "experiment safely" way)
# ============================================
# Branches let you work on different features

# List branches
git branch

# Create new branch
git branch feature-branch

# Switch to branch
git checkout feature-branch

# Create and switch in one command
git checkout -b feature-branch

# Merge branch into current branch
git merge feature-branch

# Delete branch
git branch -d feature-branch

# ============================================
# NEOVIM TIP
# ============================================
# Git commands are ESSENTIAL in Neovim workflow!
#
# Use :terminal for git operations:
#   git status              - Check what changed
#   git add .               - Stage all changes
#   git commit -m "message" - Commit changes
#   git push                - Push to remote
#
# Or use :!command to run git commands:
#   :!git status
#   :!git add %
#   :!git commit -m "Update file"
#
# Pro tip: Use Neovim's built-in git plugins (like gitsigns, fugitive)
# But terminal commands are great for quick git operations!
#
# Even better workflow:
# 1. :terminal (open terminal)
# 2. git status (see what changed)
# 3. git add . (stage changes)
# 4. git commit -m "message" (commit)
# 5. git push (push to remote)
# All without leaving Neovim!

echo ""
echo "Try these commands:"
echo "  git status                    - Check repository status"
echo "  git add .                     - Stage all changes"
echo "  git commit -m 'message'       - Commit changes"
echo "  git push                      - Push to remote"
echo "  git pull                      - Pull latest changes"
echo "  git log --oneline             - View commit history"
echo "  git branch                    - List branches"
echo "  git checkout -b new-branch   - Create and switch to new branch"


