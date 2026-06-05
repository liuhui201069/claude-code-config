#!/bin/bash
# Push Claude Code configuration to GitHub

CONFIG_DIR="$HOME/claude-config-backup"
REPO_NAME="${1:-claude-code-config}"

echo "Claude Code Configuration - GitHub Push Script"
echo "=============================================="
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "GitHub CLI (gh) is not installed."
    echo "Please install it first:"
    echo "  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg"
    echo "  echo \"deb [arch=\$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null"
    echo "  sudo apt update"
    echo "  sudo apt install gh"
    echo ""
    echo "Then authenticate:"
    echo "  gh auth login"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    echo "You need to authenticate with GitHub first:"
    echo "  gh auth login"
    exit 1
fi

# Navigate to config directory
cd "$CONFIG_DIR" || exit 1

# Initialize git repo if not already
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit: Claude Code CLI configuration"
    echo "✓ Git repository initialized"
else
    echo "Git repository already exists"
fi

# Create GitHub repo and push
echo ""
echo "Creating GitHub repository: $REPO_NAME"
gh repo create "$REPO_NAME" --public --source=. --push || {
    echo ""
    echo "If repository already exists, you can push manually:"
    echo "  cd $CONFIG_DIR"
    echo "  git remote add origin git@github.com:<username>/$REPO_NAME.git"
    echo "  git push -u origin main"
    exit 1
}

echo ""
echo "✓ Done! Your configuration is now at:"
echo "  https://github.com/$(gh api user --jq .login)/$REPO_NAME"
