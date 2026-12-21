#!/bin/sh
# Interactive steps to run after init.sh. Credentials are entered here, never stored in this repo.
set -eu

# GitHub CLI login, and use it as git's credential helper
gh auth login
gh auth setup-git

# Git identity
printf "Git user.name: "; read -r name
printf "Git user.email: "; read -r email
git config --global user.name "$name"
git config --global user.email "$email"

# Tailscale login
sudo tailscale up

# Claude Code login (exit with /exit once signed in)
claude

echo
echo "Manual steps left:"
echo "  - Sign in to Claude Desktop"
echo "  - Sign in to Google Chrome"
echo "  - Sign in to Spotify"
echo "  - Sign in to VS Code settings sync"
