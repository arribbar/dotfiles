# Homebrew's PATH/MANPATH/FPATH come from `brew shellenv` in ~/.zprofile.
# Dotfiles scripts take precedence. No relative entries (./bin): a cloned
# repo could otherwise shadow system commands.
export PATH="$DOTFILES/bin:$PATH"
