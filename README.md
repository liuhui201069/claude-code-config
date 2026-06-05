# Claude Code CLI Configuration

This repository contains the configuration files for Claude Code CLI with auto-completion and root environment support.

## Files

- `claude.bash` - Bash completion script for Claude Code CLI
- `_claude` - Zsh completion script for Claude Code CLI
- `.zshrc` - Zsh configuration with Claude Code setup

## Installation

### Zsh (Recommended)

1. Copy the completion script:
```bash
mkdir -p ~/.claude/completions
cp _claude ~/.claude/completions/
```

2. Add to your `~/.zshrc`:
```bash
# Skip zsh compinit security check
ZSH_DISABLE_COMPFIX=true

# Add Claude Code CLI completion to fpath
fpath=(~/.claude/completions $fpath)

# Manually register claude completion (needed for oh-my-zsh)
_register_claude_completion() {
  autoload -Uz _claude
  compdef _claude claude 2>/dev/null || true
}
_register_claude_completion

# Claude Code wrapper for root environment
# Allows using --dangerously-skip-permissions with sudo/root
claude() {
  IS_SANDBOX=1 command claude "$@"
}
```

3. Reload your shell:
```bash
source ~/.zshrc
```

### Bash

1. Copy the completion script:
```bash
mkdir -p ~/.claude/completions
cp claude.bash ~/.claude/completions/
```

2. Add to your `~/.bashrc`:
```bash
# Claude Code CLI completion
source ~/.claude/completions/claude.bash
```

3. Reload your shell:
```bash
source ~/.bashrc
```

## Features

### Auto-completion

- Top-level options: `--help`, `--model`, `--debug`, etc.
- Subcommands: `mcp`, `auth`, `plugin`, `agents`, etc.
- Nested subcommands: `mcp add`, `auth login`, etc.
- Option values: `--effort` → `low/medium/high/max`, etc.
- File paths where applicable

### Root/Sudo Support

The `IS_SANDBOX=1` environment variable allows using `--dangerously-skip-permissions` in root environments.

## Usage Examples

```bash
# List available commands
claude <TAB>

# Show all options
claude --<TAB>

# MCP subcommands
claude mcp <TAB>
claude mcp add <TAB>

# With root permissions
claude --dangerously-skip-permissions -p "your prompt"
```

## Date Created

2026-06-05

## Compatibility

- Claude Code CLI version: 2.1.163
- Tested with: Zsh (oh-my-zsh) and Bash
- OS: Linux
