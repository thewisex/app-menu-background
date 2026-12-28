#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "$0")" && pwd)
extension_dir="$HOME/.local/share/gnome-shell/extensions/app-menu-background@thewisex.local"

mkdir -p "$extension_dir"
cp "$script_dir/metadata.json" "$script_dir/extension.js" "$script_dir/stylesheet.css" "$script_dir/background.svg" "$extension_dir/"
if command -v gnome-extensions >/dev/null 2>&1; then
    gnome-extensions disable app-menu-background@thewisex.local >/dev/null 2>&1 || true
    gnome-extensions enable app-menu-background@thewisex.local || true
fi
printf 'Installed to %s\nIf it still shows an error, run: gnome-extensions info app-menu-background@thewisex.local\n' "$extension_dir"
