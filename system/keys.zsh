# Copy my SSH public key to the clipboard (from ~/.ssh, else the SSH agent,
# e.g. 1Password).
pubkey() {
  local key
  key=$(cat ~/.ssh/id_ed25519.pub ~/.ssh/id_rsa.pub 2>/dev/null | head -1)
  [[ -z "$key" ]] && key=$(ssh-add -L 2>/dev/null | head -1)
  if [[ -z "$key" ]]; then
    echo '=> No public key found.' >&2
    return 1
  fi
  print -rn -- "$key" | pbcopy
  echo '=> Public key copied to pasteboard.'
}
