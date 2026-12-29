#!/bin/sh
# Installs (or removes) the OpenCode Desktop stash plugin.
#   curl -fsSL https://get.eshayat.com/opencode-stash/install.sh | sh
#   curl -fsSL https://get.eshayat.com/opencode-stash/install.sh | sh -s -- --uninstall
set -eu

main() {
  base="${STASH_BASE_URL:-https://get.eshayat.com/opencode-stash}"
  config="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
  target="$config/plugins/stash"

  case "${1:-}" in
    --uninstall)
      rm -f "$target/init.js" "$target/plugin.toml"
      rmdir "$target" 2>/dev/null || true
      echo "Stash removed. Restart OpenCode Desktop."
      return
      ;;
    "") ;;
    *)
      echo "Unknown option: $1 (the only option is --uninstall)" >&2
      return 1
      ;;
  esac

  command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; return 1; }

  # Download both files before touching an existing install.
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  for file in plugin.toml init.js; do
    curl -fsSL "$base/plugin/$file" -o "$tmp/$file"
  done

  mkdir -p "$target"
  cp "$tmp/plugin.toml" "$tmp/init.js" "$target/"

  echo "Stash installed in $target"
  echo "Now quit OpenCode Desktop, open it again, and allow the plugin when asked."
}

main "$@"
