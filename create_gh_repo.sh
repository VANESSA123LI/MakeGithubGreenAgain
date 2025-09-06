#!/bin/bash

# Check if a repo name was provided
if [ -z "$1" ]; then
  echo "Usage: $0 <repo-name>"
  exit 1
fi

# Check if GitHub CLI is installed
if ! command -v gh &> /dev/null; then
  echo "Error: GitHub CLI (gh) is not installed."
  echo ""
  echo "To install GitHub CLI on macOS:"
  echo "1. Install Homebrew first:"
  echo "   /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
  echo ""
  echo "2. Then install GitHub CLI:"
  echo "   brew install gh"
  echo ""
  echo "3. Authenticate with GitHub:"
  echo "   gh auth login"
  echo ""
  echo "Alternatively, you can download GitHub CLI directly from:"
  echo "https://github.com/cli/cli/releases/latest"
  exit 1
fi

REPO_NAME=$1

gh repo create "$REPO_NAME" --private --source=. --remote=origin --push
