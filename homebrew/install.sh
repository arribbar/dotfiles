#!/bin/sh
#
# Homebrew
#
# Installs Homebrew if missing (official installer, macOS and Linux), then
# installs the weekly "updates pending" reminder as a launchd agent on macOS.

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

if ! command -v brew >/dev/null 2>&1
then
  echo "  Installing Homebrew for you."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ "$(uname)" = "Darwin" ]
then
  label="com.dotfiles.brew-outdated"
  agent="$HOME/Library/LaunchAgents/$label.plist"
  mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
  sed "s|__HOME__|$HOME|g" "$DOTFILES/homebrew/$label.plist.template" > "$agent"
  launchctl bootout "gui/$(id -u)/$label" 2>/dev/null
  launchctl bootstrap "gui/$(id -u)" "$agent" && echo "  Weekly Homebrew reminder installed ($label)."
fi

exit 0
