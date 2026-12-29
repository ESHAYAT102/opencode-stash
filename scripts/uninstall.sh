#!/usr/bin/env sh
# Removes the OpenCode Desktop stash plugin.
#   curl -fsSL https://get.eshayat.com/opencode-stash/scripts/uninstall.sh | sh
set -eu

target="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}/plugins/stash"

if [ -d "$target" ]; then
	rm -f "$target/init.js" "$target/plugin.toml"
	rmdir "$target" 2>/dev/null || true
	echo "removed stash from $target"
	echo "restart OpenCode Desktop"
else
	echo "stash was not found at $target"
fi
