#!/bin/bash
# Claude Code CLI Configuration Installer
# This script installs the completion scripts and shell configuration

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Detect shell
SHELL_TYPE=$(basename "$SHELL")
echo -e "${GREEN}Detected shell: $SHELL_TYPE${NC}"

# Create completions directory
echo "Creating completions directory..."
mkdir -p ~/.claude/completions

# Copy completion files
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/_claude" ~/.claude/completions/ 2>/dev/null || echo "Note: _claude not found (Zsh only)"
cp "$SCRIPT_DIR/claude.bash" ~/.claude/completions/ 2>/dev/null || echo "Note: claude.bash not found (Bash only)"

# Configure based on shell
if [ "$SHELL_TYPE" = "zsh" ]; then
    echo -e "${GREEN}Configuring Zsh...${NC}"

    # Check if already configured
    if grep -q "claude-completions" ~/.zshrc 2>/dev/null; then
        echo -e "${YELLOW}Zsh already configured. Skipping...${NC}"
    else
        # Add configuration to .zshrc
        cat >> ~/.zshrc << 'EOF'

# ===== Claude Code CLI Configuration =====
# Skip zsh compinit security check
ZSH_DISABLE_COMPFIX=true

# Add Claude Code CLI completion to fpath
fpath=(~/.claude/completions $fpath)

# Manually register claude completion
_register_claude_completion() {
  autoload -Uz _claude
  compdef _claude claude 2>/dev/null || true
}
_register_claude_completion

# Claude Code wrapper for root environment
claude() {
  IS_SANDBOX=1 command claude "$@"
}
# ===== End Claude Code CLI Configuration =====
EOF
        echo -e "${GREEN}Added configuration to ~/.zshrc${NC}"
    fi

    echo -e "${GREEN}✓ Zsh configuration complete!${NC}"
    echo "Run 'source ~/.zshrc' to apply changes"

elif [ "$SHELL_TYPE" = "bash" ]; then
    echo -e "${GREEN}Configuring Bash...${NC}"

    # Check if already configured
    if grep -q "claude.bash" ~/.bashrc 2>/dev/null; then
        echo -e "${YELLOW}Bash already configured. Skipping...${NC}"
    else
        # Add configuration to .bashrc
        cat >> ~/.bashrc << 'EOF'

# ===== Claude Code CLI Configuration =====
# Bash completion
source ~/.claude/completions/claude.bash

# Claude Code wrapper for root environment
claude() {
  IS_SANDBOX=1 command claude "$@"
}
# ===== End Claude Code CLI Configuration =====
EOF
        echo -e "${GREEN}Added configuration to ~/.bashrc${NC}"
    fi

    echo -e "${GREEN}✓ Bash configuration complete!${NC}"
    echo "Run 'source ~/.bashrc' to apply changes"

else
    echo -e "${RED}Unsupported shell: $SHELL_TYPE${NC}"
    echo "This installer supports Zsh and Bash only."
    exit 1
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo "Please restart your shell or run:"
if [ "$SHELL_TYPE" = "zsh" ]; then
    echo "  source ~/.zshrc"
else
    echo "  source ~/.bashrc"
fi
