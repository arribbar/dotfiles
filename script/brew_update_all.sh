#!/bin/zsh

echo "Updating Homebrew..."
brew update

echo "Upgrading formulas..."
brew upgrade

echo "Upgrading casks..."
brew upgrade --cask

echo "Upgrading App Store apps..."
mas upgrade

echo "Cleaning Homebrew..."
brew cleanup

echo "Checking Homebrew..."
brew doctor
