#!/bin/bash
# ============================================
# 06: PROCESSES IN MAC TERMINAL
# ============================================
# Managing running programs and tasks
# Sometimes things misbehave and need to be stopped
# (We've all been there - that one process that won't die)

# ============================================
# LIST PROCESSES (The "what's running?" way)
# ============================================
# ps shows running processes
# This is like Activity Monitor, but for terminal nerds!

# List all processes for current user
ps

# List all processes with details
ps aux

# List processes by name
ps aux | grep chrome

# List processes in tree format (shows parent-child relationships)
ps auxf

# List processes with specific columns
ps -eo pid,comm,args

# ============================================
# KILL PROCESSES (The "kill it!" way)
# ============================================
# kill stops (kills) a running process
# Be careful - this can stop important things!

# Kill process by ID
kill 1234

# Kill process by name (find it first, then kill)
ps aux | grep chrome
kill 1234

# Force kill (when process won't respond)
kill -9 1234

# Kill all processes matching name
pkill chrome

# Force kill all processes matching name
pkill -9 chrome

# Kill process by name (safer - shows what will be killed)
killall chrome

# ============================================
# BACKGROUND JOBS (The multitasking way)
# ============================================
# Jobs let you run commands in the background
# This is like running multiple things at once!

# Run command in background (add & at end)
sleep 100 &

# List all jobs
jobs

# Bring job to foreground
fg %1

# Send job to background
bg %1

# Kill a job
kill %1

# ============================================
# TOP/HTOP (The "monitor everything" way)
# ============================================
# top shows running processes in real-time
# htop is better (if installed)

# Show running processes (live updating)
top
# Press q to quit

# If htop is installed (better than top!)
# htop
# Press q to quit

# ============================================
# NEOVIM TIP
# ============================================
# Process management is useful when working with Neovim!
#
# Use :terminal to manage processes:
#   ps aux | grep nvim              - Check if Neovim is running
#   ps aux | grep chrome            - Find Chrome processes
#   kill 1234                      - Kill a process by ID
#   pkill chrome                   - Kill all Chrome processes
#
# Or use :!command to run process commands:
#   :!ps aux
#   :!kill 1234
#
# Pro tip: If Neovim freezes, you can open a new terminal and:
#   ps aux | grep nvim
#   kill -9 <process_id>
# But hopefully you never need to do that!
#
# Background jobs are great for long-running tasks:
#   git clone https://repo.git &
#   jobs
#   fg %1

echo ""
echo "Try these commands:"
echo "  ps aux                       - List all processes"
echo "  ps aux | grep chrome         - Find specific process"
echo "  kill 1234                   - Kill process by ID"
echo "  kill -9 1234                - Force kill process"
echo "  pkill chrome                - Kill all processes matching name"
echo "  jobs                        - List background jobs"
echo "  fg %1                       - Bring job to foreground"
echo "  bg %1                       - Send job to background"
echo "  top                         - Monitor processes (live)"


