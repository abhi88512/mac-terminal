#!/bin/bash
# ============================================
# 02: FILE OPERATIONS IN MAC TERMINAL
# ============================================
# Creating, deleting, moving, and copying files
# These are the commands that let you actually DO stuff
# (Because just looking at files is boring)

# ============================================
# CREATE FILES (Making something from nothing)
# ============================================
# touch creates files (or updates their timestamp if they exist)
# It's like saying "I want this file to exist" and it does!

# Create a new file
touch test.txt

# Create multiple files at once
touch file1.txt file2.txt file3.txt

# Create a file with content
echo "Hello World" > readme.txt

# Append to a file
echo "More content" >> readme.txt

# Create a file with multiple lines
cat > hello.txt << EOF
Line 1
Line 2
Line 3
EOF

# ============================================
# CREATE DIRECTORIES (Making folders)
# ============================================
# mkdir creates directories (folders)
# It's short for "make directory" (because typing is hard)

# Create a directory
mkdir myfolder

# Create multiple directories
mkdir folder1 folder2 folder3

# Create nested directories (parent directories too)
mkdir -p parent/child/grandchild

# ============================================
# DELETE FILES (The dangerous part)
# ============================================
# rm removes files (be careful - deleted is deleted!)
# It's short for "remove" (because typing is REALLY hard)

# Delete a file
rm test.txt

# Delete multiple files
rm file1.txt file2.txt file3.txt

# Delete files matching pattern
rm *.txt

# Delete directory (must be empty first)
rmdir myfolder

# Delete directory and all contents (VERY dangerous!)
rm -r myfolder

# Force delete (no confirmation - be VERY careful!)
rm -rf myfolder

# Delete with confirmation (safer!)
rm -i file.txt

# ============================================
# COPY AND MOVE FILES (The organizing part)
# ============================================
# cp copies files
# mv moves (or renames) files

# Copy a file
cp source.txt destination.txt

# Copy a directory (recursively)
cp -r myfolder myfolder_backup

# Copy multiple files
cp file1.txt file2.txt destination_folder/

# Move a file (cut and paste)
mv oldname.txt newname.txt

# Move a file to a different directory
mv file.txt ~/Documents/

# Move multiple files
mv file1.txt file2.txt destination_folder/

# ============================================
# NEOVIM TIP
# ============================================
# In Neovim, you often need to create, delete, or move files
# Instead of opening Finder, use terminal commands!
#
# Try this workflow:
# 1. :terminal (open terminal in Neovim)
# 2. mkdir new-project (create folder)
# 3. cd new-project (enter folder)
# 4. touch file.txt (create file)
# 5. nvim file.txt (open file in Neovim)
#
# Or use :!command to run commands without leaving Neovim:
# :!mkdir new-folder
# :!rm old-file.txt
# :!mv oldname.txt newname.txt

echo ""
echo "Try these commands:"
echo "  touch test.txt              - Create a file"
echo "  mkdir myfolder             - Create a folder"
echo "  rm test.txt                - Delete a file"
echo "  cp source.txt dest.txt     - Copy a file"
echo "  mv oldname.txt newname.txt - Rename/move a file"
echo "  rm -r myfolder             - Delete a folder and contents (careful!)"


