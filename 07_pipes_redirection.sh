#!/bin/bash
# ============================================
# 07: PIPES AND REDIRECTION IN MAC TERMINAL
# ============================================
# Connecting commands like LEGO blocks
# Pipes pass data from one command to another
# Redirection sends output to files
# (It's like having a superpower!)

# ============================================
# PIPES (The "connect commands" way)
# ============================================
# The | symbol pipes output from one command to another
# This is how you chain commands together!

# List files and pipe to more (for viewing)
ls | more

# List files and pipe to grep (filter)
ls | grep "test"

# List processes and filter by name
ps aux | grep chrome

# List files and count them
ls | wc -l

# List files, filter, and sort
ls | grep ".txt" | sort

# ============================================
# REDIRECTION (The "send to file" way)
# ============================================
# > redirects output to file (overwrites)
# >> redirects output to file (appends)
# < redirects input from file

# Write output to file (overwrites if exists)
echo "Hello World" > file.txt

# Append output to file (adds to end)
echo "More content" >> file.txt

# Read input from file
cat < file.txt

# Redirect both stdout and stderr
command > output.txt 2>&1

# Redirect stdout to file, stderr to another
command > output.txt 2> errors.txt

# Discard output (send to /dev/null)
command > /dev/null 2>&1

# ============================================
# COMBINING PIPES AND REDIRECTION
# ============================================
# You can combine pipes and redirection!

# List files, filter, and save to file
ls | grep ".txt" > text_files.txt

# Search files and save results
grep -r "TODO" . > todos.txt

# Count lines in filtered output
ls | grep ".txt" | wc -l > count.txt

# ============================================
# COMMON PIPE COMBINATIONS
# ============================================
# These are super useful patterns!

# Find and count
find . -name "*.txt" | wc -l

# Find and open in Neovim
find . -name "*.lua" | xargs nvim

# Find and delete (careful!)
find . -name "*.tmp" | xargs rm

# Search and show line numbers
grep -n "error" *.txt | head -10

# Sort and show unique
cat file.txt | sort | uniq

# Sort and count
cat file.txt | sort | uniq | wc -l

# ============================================
# ADVANCED REDIRECTION
# ============================================
# More redirection tricks!

# Redirect stdout to file, stderr to screen
command > output.txt

# Redirect stdout to screen, stderr to file
command 2> errors.txt

# Redirect both to same file
command > output.txt 2>&1

# Append both stdout and stderr
command >> output.txt 2>&1

# ============================================
# NEOVIM TIP
# ============================================
# Pipes and redirection are SUPER useful in Neovim workflow!
#
# Use :terminal for complex commands:
#   ls | grep ".txt" | wc -l
#   find . -name "*.lua" | xargs nvim
#   grep -r "TODO" . > todos.txt
#
# Or use :!command to run piped commands:
#   :!ls | grep "test"
#   :!find . -name "*.md"
#
# Pro tip: Chain commands to find what you need:
#   1. Find all .txt files: find . -name "*.txt"
#   2. Search for "TODO": find . -name "*.txt" | xargs grep "TODO"
#   3. Count results: find . -name "*.txt" | xargs grep "TODO" | wc -l
#
# Even better: Use pipes to process file lists before opening in Neovim!
#   find . -name "*.lua" | xargs nvim
#
# Redirect output to file, then read in Neovim:
#   :!grep -r "TODO" . > todos.txt
#   :r todos.txt

echo ""
echo "Try these commands:"
echo "  ls | grep 'test'              - Pipe output to filter"
echo "  echo 'Hello' > file.txt       - Redirect output to file"
echo "  echo 'More' >> file.txt       - Append to file"
echo "  command > output.txt 2>&1     - Redirect stdout and stderr"
echo "  find . -name '*.txt' | wc -l  - Find and count"
echo "  find . -name '*.lua' | xargs nvim - Find and open in Neovim"


