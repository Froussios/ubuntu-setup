# ubuntu-setup

My personal setup for new Ubuntu machines.

This repo is public: it must never contain keys, tokens or other secrets. Anything that needs credentials is done by hand in `followup.sh`.

## Usage

```sh
./init.sh
```

Installs base packages, Homebrew, Claude Code and Claude Desktop, VS Code, Ghostty, Spotify, the GitHub CLI, Clang, Bazel (via Bazelisk), Tailscale and Google Chrome.

Then, in a new shell (so Homebrew is on the `PATH`):

```sh
./followup.sh
```

Logs in to GitHub (and sets it up as git's credential helper), asks for your git name and email, connects to Tailscale, starts Claude Code so you can sign in, and lists the apps left to sign in to by hand.
