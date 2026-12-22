#!/bin/sh
set -eu

sudo apt update
sudo apt upgrade -y
sudo apt install -y curl git wget gpg

# Homebrew
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
BREW_ENV='eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"'
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
grep -qxF "$BREW_ENV" ~/.bashrc || echo "$BREW_ENV" >> ~/.bashrc

# Claude
# curl -fsSL https://claude.ai/install.sh | bash
brew install --cask claude-code
sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc https://downloads.claude.ai/claude-desktop/key.asc
gpg --show-keys /usr/share/keyrings/claude-desktop-archive-keyring.asc
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-desktop.list
sudo apt update
sudo apt install -y claude-desktop

# VSCode, Ghostty, Spotify
sudo snap install code --classic
sudo snap install ghostty --classic
sudo snap install spotify

brew install gh

# Clang, and Bazel through Bazelisk (installs a `bazel` command that fetches the version a project pins)
sudo apt install -y clang
brew install bazelisk

# Tailscale
curl -fsSL https://tailscale.com/install.sh | sh
# Log in with followup.sh

# Chrome
CHROME_DIR="$(mktemp -d)"
chmod 755 "$CHROME_DIR" # let apt's _apt user read the .deb
wget -O "$CHROME_DIR/google-chrome-stable_current_amd64.deb" https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install -y "$CHROME_DIR/google-chrome-stable_current_amd64.deb"
rm -rf "$CHROME_DIR"
