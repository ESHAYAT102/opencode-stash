#!/usr/bin/env sh
# Installs or updates the OpenCode Desktop stash plugin.
#   curl -fsSL https://get.eshayat.com/opencode-stash/scripts/install.sh | sh
set -eu

base="${STASH_BASE_URL:-https://get.eshayat.com/opencode-stash}"
target="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}/plugins/stash"
tmp=""

cleanup() {
	if [ -n "$tmp" ]; then
		rm -rf "$tmp"
	fi
}
trap cleanup EXIT

main() {
	command -v curl >/dev/null 2>&1 || { echo "error: curl is required" >&2; exit 1; }

	# Download both files before touching an existing install.
	tmp="$(mktemp -d)"
	for file in plugin.toml init.js; do
		curl -fsSL "$base/plugin/$file" -o "$tmp/$file"
	done

	mkdir -p "$target"
	cp "$tmp/plugin.toml" "$tmp/init.js" "$target/"

	echo "installed stash to $target"
	echo "quit OpenCode Desktop, open it again, and allow the plugin when asked"
}

main
