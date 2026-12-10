# macOS system updates.
#
# Run by `dot` / `script/install`. By default only lists pending updates, so
# `dot` never blocks on a sudo prompt or installs an OS update by surprise.
# To install them in the same run:  DOT_SOFTWAREUPDATE=1 dot

if [ "$DOT_SOFTWAREUPDATE" = "1" ]
then
  echo "› sudo softwareupdate -i -a"
  sudo softwareupdate -i -a
else
  echo "› softwareupdate -l (install with: sudo softwareupdate -ia)"
  softwareupdate -l 2>&1 | grep -E '^\s*\*|No new software' || true
fi
