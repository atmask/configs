#!/usr/bin/env bash
# Symlink the configs in this repo into their expected locations.
#
# Usage: ./install.sh [-n]
#   -n  dry run: print what would change without touching anything
#
# Existing files that would be replaced are moved into a timestamped
# backup directory under ~/.config/.configs-backup-<timestamp>/.

set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP="$CONFIG/.configs-backup-$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

[[ "${1:-}" == "-n" ]] && DRY_RUN=1

run() {
  if (( DRY_RUN )); then echo "  would: $*"; else "$@"; fi
}

# link <repo-relative source> <absolute destination>
link() {
  local src="$REPO/$1" dst="$2"

  if [[ ! -e "$src" ]]; then
    echo "skip     $1 (not in repo)"
    return
  fi

  # -ef follows symlinks, so an existing link to the same place is a no-op
  if [[ -L "$dst" && "$dst" -ef "$src" ]]; then
    echo "ok       $dst"
    return
  fi

  if [[ -e "$dst" || -L "$dst" ]]; then
    local rel="${dst#"$HOME"/}"
    echo "backup   $dst -> $BACKUP/$rel"
    run mkdir -p "$(dirname "$BACKUP/$rel")"
    run mv "$dst" "$BACKUP/$rel"
  fi

  echo "link     $dst -> $src"
  run mkdir -p "$(dirname "$dst")"
  run ln -s "$src" "$dst"
}

# Whole directories owned entirely by this repo
link nvim          "$CONFIG/nvim"
link kitty         "$CONFIG/kitty"
link direnv        "$CONFIG/direnv"
link starship.toml "$CONFIG/starship.toml"

# Single files inside directories the apps also write state into
link rex/init.lua       "$CONFIG/rex/init.lua"
link herdr/config.toml  "$CONFIG/herdr/config.toml"
link neru/config.toml   "$CONFIG/neru/config.toml"

# herdr-app keeps sockets, telemetry and built-in mods alongside user config,
# so link each user-owned item individually
link herdr-app/settings.json "$CONFIG/herdr-app/settings.json"
link herdr-app/keys.json     "$CONFIG/herdr-app/keys.json"
for dir in layouts mods themes; do
  for item in "$REPO/herdr-app/$dir"/*; do
    [[ -e "$item" ]] || continue
    link "herdr-app/$dir/$(basename "$item")" "$CONFIG/herdr-app/$dir/$(basename "$item")"
  done
done
