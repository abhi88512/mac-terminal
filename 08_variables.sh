#!/bin/bash
# ============================================
# 08: VARIABLES IN MAC TERMINAL
# ============================================
# Storing data for later use
# Variables are like boxes you put stuff in
# (Because remembering everything is hard)

# ============================================
# BASIC VARIABLES (The "store stuff" way)
# ============================================
# Variables don't need $ when assigning
# But need $ when using (to get the value!)

# Create a variable
name="Alice"
age=25

# Use a variable
echo $name
echo "Age: $age"

# Use variable in string
echo "Hello, $name!"

# Variables are dynamic (they can change!)
counter=0
counter=$((counter + 1))
echo "Counter: $counter"

# ============================================
# VARIABLE TYPES (The "be specific" way)
# ============================================
# Bash treats everything as strings, but you can do math!

# String (text)
text="Hello World"

# Number (but stored as string)
number=42

# Array (list of items)
items=("apple" "banana" "cherry")

# Access array elements
echo ${items[0]}  # apple (arrays are 0-indexed!)
echo ${items[1]}  # banana
echo ${items[2]}  # cherry

# Get all array elements
echo ${items[@]}

# Get array length
echo ${#items[@]}

# ============================================
# ENVIRONMENT VARIABLES (The "system stuff" way)
# ============================================
# Environment variables are system-wide settings
# Access them with $ prefix

# Get PATH environment variable
echo $PATH

# Get USERNAME
echo $USER

# Get HOME directory
echo $HOME

# Get current directory
echo $PWD

# Set environment variable (for current session)
export MY_VAR="my value"

# View all environment variables
env

# ============================================
# VARIABLE SUBSTITUTION (The "tricks" way)
# ============================================
# Bash has some cool variable tricks!

# Default value (if variable is empty)
name=${NAME:-"DefaultName"}
echo $name

# Required variable (error if empty)
name=${NAME:?"NAME is required!"}

# Remove prefix from variable
path="/usr/local/bin"
echo ${path#/usr}  # /local/bin

# Remove suffix from variable
file="file.txt"
echo ${file%.txt}  # file

# ============================================
# COMMAND SUBSTITUTION (The "run command" way)
# ============================================
# Store command output in variable!

# Using backticks (old way)
files=`ls`
echo $files

# Using $() (newer way - preferred!)
files=$(ls)
echo $files

# Store current date
current_date=$(date)
echo "Today is: $current_date"

# Store file count
count=$(ls | wc -l)
echo "File count: $count"

# ============================================
# NEOVIM TIP
# ============================================
# Variables are useful for Neovim workflows!
#
# Use variables to store paths:
#   project_path="$HOME/Projects/my-project"
#   cd $project_path
#   nvim .
#
# Use environment variables for configuration:
#   export EDITOR="nvim"
#   export NVIM_CONFIG="$HOME/.config/nvim"
#
# Or use :terminal to work with variables:
#   :terminal
#   files=$(find . -name "*.lua")
#   echo $files
#   nvim $files
#
# Pro tip: Store command output in variable, then use it:
#   files=$(find . -name "*.txt")
#   nvim $files
#
# Or use in one line:
#   nvim $(find . -name "*.lua")

echo ""
echo "Try these commands:"
echo "  name='Alice'              - Create a variable"
echo "  echo \$name               - Use a variable"
echo "  echo \$PATH               - Access PATH environment variable"
echo "  echo \$HOME               - Get home directory"
echo "  env                      - List all environment variables"
echo "  files=\$(ls)              - Store command output in variable"
echo "  echo \$files              - Use stored command output"


