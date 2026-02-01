# Claude Project Launcher

Interactive terminal launcher for managing [Claude Code](https://docs.anthropic.com/en/docs/claude-code) projects.

![Demo](https://img.shields.io/badge/shell-zsh-blue) ![Platform](https://img.shields.io/badge/platform-macOS-lightgrey)

## Features

- **Project selection** - numbered menu of all your projects
- **Context preview** - shows last session notes (`.context.md`) before launching
- **Quick temp session** - disposable workspace with auto-cleanup (7 days)
- **New project wizard** - creates folder structure with README and context template
- **Visual indicators** - clipboard icon shows which projects have saved context

## Screenshot

```
╭─────────────────────────────────────╮
│      🤖 Claude Projects Launcher    │
╰─────────────────────────────────────╯

Available projects:

  1) My App 📋
  2) Another Project
  3) Side Project 📋

  h) 🏠 Main folder (claude-projects)
  t) ⚡ Temp (quick session)
  n) ➕ New project
  q) ❌ Quit

Select option:
```

## Requirements

- macOS (tested on Apple Silicon)
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed via Homebrew
- zsh shell

## Installation

1. Clone this repository:
```bash
git clone https://github.com/anoth3rus3r/claude-project-launcher.git
cd claude-project-launcher
```

2. Make the script executable:
```bash
chmod +x claude-launcher.sh
```

3. Create your projects directory:
```bash
mkdir -p ~/claude-projects
```

4. Add an alias to your `~/.zshrc`:
```bash
alias claude="~/path/to/claude-launcher.sh"
```

5. Reload your shell:
```bash
source ~/.zshrc
```

## Usage

Simply run:
```bash
claude
```

Then select a project by number, or use:
- `h` - open main projects folder
- `t` - quick temp session (files auto-delete after 7 days)
- `n` - create new project
- `q` - quit

## Configuration

The script assumes:
- Projects live in `~/claude-projects/`
- Claude Code is installed at `/opt/homebrew/bin/claude`

Edit the script to change these paths if needed.

## Project Structure

Each project can have:
```
project/
├── .context.md    # Session notes (shown on launch)
├── README.md      # Project description
└── ...            # Your code
```

## License

MIT
