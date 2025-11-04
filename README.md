# Mac Terminal Learning Adventure (For Neovim Nerds)

Welcome to my chaotic journey into the world of Mac Terminal! This is where I'm figuring out how to make bash/zsh do things (hopefully the right things, because let's be honest - we're all just trying to use Neovim without breaking our machines).

## What's Inside This Mess?

I've split my learning into bite-sized files (max 3 concepts per file) because my brain can only handle so much terminal at once. Think of it as a choose-your-own-adventure, but for learning terminal commands that will make you a Neovim wizard!

### The Learning Path (AKA: What I've Figured Out So Far)

**The Basics (Start Here!):**
- Basic Navigation - cd, ls, pwd (the holy trinity of terminal commands)
- File Operations - creating, deleting, moving files (without accidentally nuking your project)
- Reading Files - because sometimes you need to peek at stuff without opening Neovim
- Finding Files - because losing files is a developer's worst nightmare

**Git & Version Control (The Savior):**
- Git Commands - status, add, commit, push, pull (because version control is life)
- Branching & Merging - because sometimes you need to go wild with your code

**Process Management (The Power):**
- Processes - seeing what's running (and killing things when they misbehave)
- Jobs - running things in the background (because multitasking is cool)

**The Magic Stuff:**
- Pipes & Redirection - connecting commands like LEGO blocks (but way cooler)
- Variables - storing stuff in memory (because remembering is hard)
- Aliases - shortcuts because typing is hard (and we're lazy)

**Neovim Integration (The Holy Grail):**
- Running Neovim from terminal - because that's the whole point!
- Terminal commands in Neovim - because sometimes you need terminal IN your editor
- Workflow tips - making your life easier (because we all need help)

## How to Run This Chaos

```bash
# Make the file executable (if needed)
chmod +x 01_basic_navigation.sh

# Run it
./01_basic_navigation.sh

# Or just source it to see the examples
source 01_basic_navigation.sh
```

Just pick a file and run it. Most of them have examples you can play with! The files are numbered (01, 02, 03...) but you don't have to follow them in order. Jump around! Experiment! Break things! That's how you learn!

## The Great Mysteries Solved

- **Why is everything case-sensitive?** Because Unix said so, and Unix is ancient and wise (or at least stubborn). `ls` is not `LS` - case matters!
- **Why do I need `./` before scripts?** Because bash is paranoid about PATH (and honestly, good for it). But it's annoying when you're learning.
- **Why is `~` my home directory?** Because `~` is shorter than typing `/Users/yourname` and terminal developers were lazy (we love them for it).
- **Why does `rm` not go to trash?** Because Unix is brutal - deleted is deleted. Use `rm -i` for safety, or `trash` command if you installed it.
- **Why use `zsh` over `bash`?** Because Apple said so (since Catalina), and it has better autocomplete. But honestly, they're pretty similar for basic stuff.

## Fun Facts That May or May Not Help

- `ls` is short for "list" (because typing is hard)
- `cd` is short for "change directory" (because typing is really hard)
- `rm` is short for "remove" (because typing is REALLY hard)
- `$` is for variables (because `$` means "money" and variables are valuable... or something)
- `~` is your home directory (because `~` looks like a house - get it?)
- Files are limited to 3 concepts max (because my brain can only handle so much)
- Everything is case-sensitive (unlike Windows - because Unix said so)
- Mac Terminal uses zsh by default (but bash works too - they're basically siblings)
- You can use `&&` to chain commands (because why run one command when you can run two?)

## Neovim-Specific Tips

- Use `:terminal` in Neovim to open a terminal (because terminals in editors are magical)
- Press `Ctrl+\` then `Ctrl+N` to exit terminal mode in Neovim (because Vim keybindings are everywhere)
- You can run terminal commands from Neovim's command mode with `:!command` (because sometimes you need to check git status)
- Use `:term` to split terminal horizontally (because vertical splits are for peasants)
- Remember: In Neovim terminal, you're in terminal mode, not normal mode. Press `i` to type, or `Ctrl+\ Ctrl+N` to go back to normal mode!

## The Mac-Specific Quirks

- Spotlight is cool, but `find` is cooler (and faster for developers)
- `open .` opens the current directory in Finder (because GUI is sometimes nice)
- `pbcopy` and `pbpaste` interact with your clipboard (because copying is important)
- `say "hello"` makes your Mac talk (because why not - it's hilarious)

## Status: Still Learning

Made with confusion, coffee, and a healthy dose of "why does this work differently than Windows?"

---

**Pro Tip:** Start with the basics and work your way up. But honestly, you do you. Jump around. Experiment. Break things. That's how you learn! Good luck on your Neovim journey!


