#!/bin/bash
# ============================================
# 03: READING FILES IN MAC TERMINAL
# ============================================
# Viewing file contents without opening an editor
# Sometimes you just need to peek at a file
# (Because opening Neovim for everything is overkill)

# ============================================
# READ ENTIRE FILE (The simple way)
# ============================================
# cat reads and displays entire file
# It's short for "concatenate" (but we use it to read files!)

# Read entire file
cat readme.txt

# Read multiple files (concatenates them)
cat file1.txt file2.txt

# Read with line numbers
cat -n readme.txt

# ============================================
# READ FIRST/LAST LINES (The peek way)
# ============================================
# head shows first lines
# tail shows last lines
# Sometimes you just need to see the beginning or end

# Read first 10 lines (default)
head readme.txt

# Read first 5 lines
head -n 5 readme.txt

# Read last 10 lines (default)
tail readme.txt

# Read last 20 lines
tail -n 20 readme.txt

# Read last 50 lines (useful for log files!)
tail -n 50 app.log

# Follow file as it grows (watch for new lines - great for logs!)
tail -f app.log
# Press Ctrl+C to stop

# ============================================
# SEARCH IN FILES (The grep way)
# ============================================
# grep searches for text in files
# It's like "find text" but for terminal nerds!

# Search for text in a file
grep "error" readme.txt

# Search case-insensitively
grep -i "ERROR" readme.txt

# Search in multiple files
grep "TODO" *.txt

# Search recursively in all files
grep -r "TODO" .

# Search and show line numbers
grep -n "error" readme.txt

# Search and show only matching lines (not file names)
grep -h "error" *.txt

# Search for whole words only
grep -w "error" readme.txt

# Search and show context (lines before and after)
grep -C 3 "error" readme.txt

# ============================================
# VIEW FILE WITH PAGER (The less/more way)
# ============================================
# less and more let you view files page by page
# Useful for long files!

# View file with less (better than more!)
less readme.txt
# Press q to quit
# Press / to search
# Press space to scroll down
# Press b to scroll up

# View file with more (simpler, but less features)
more readme.txt

# ============================================
# NEOVIM TIP
# ============================================
# In Neovim, you can read files without leaving your editor!
#
# Use :terminal to open a terminal, then:
#   cat filename.txt        - View entire file
#   head -5 filename.txt     - View first 5 lines
#   tail -10 filename.txt   - View last 10 lines
#   grep "error" *.txt       - Search for text
#
# Or use :!command to run commands:
#   :!cat filename.txt
#   :!grep "error" *.txt
#
# Even better: Use :read to read file contents into your buffer:
#   :read filename.txt
#
# Or use :r !command to read command output:
#   :r !cat filename.txt
#   :r !head -10 filename.txt

echo ""
echo "Try these commands:"
echo "  cat filename.txt              - Read entire file"
echo "  head -n 5 filename.txt        - Read first 5 lines"
echo "  tail -n 10 filename.txt       - Read last 10 lines"
echo "  tail -f app.log               - Follow file as it grows"
echo "  grep 'error' filename.txt     - Search for text in file"
echo "  grep -r 'TODO' .              - Search recursively"
echo "  less filename.txt             - View file page by page"


