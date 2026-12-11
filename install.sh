
#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"
BINDINGS_FILE="$HOME/.config/hypr/bindings.lua"
MARKER="# BEGIN omarchy-workspace-switcher"

if [[ ! -f "$BINDINGS_FILE" ]]; then
    echo "Error: Omarchy bindings file not found:"
    echo "$BINDINGS_FILE"
    exit 1
fi

mkdir -p "$INSTALL_DIR"

install -m 0755 \
    "$REPO_DIR/scripts/omarchy-workspace-prompt" \
    "$INSTALL_DIR/omarchy-workspace-prompt"

if grep -Fq "$MARKER" "$BINDINGS_FILE"; then
    echo "Keyboard shortcuts are already installed."
else
    cp -a "$BINDINGS_FILE" "$BINDINGS_FILE.bak"

    {
        printf '\n'
        cat "$REPO_DIR/config/bindings.lua"
        printf '\n'
    } >> "$BINDINGS_FILE"

    echo "Keyboard shortcuts added."
    echo "Backup created: $BINDINGS_FILE.bak"
fi

if hyprctl reload; then
    echo "Hyprland reloaded successfully."
else
    echo "Could not reload Hyprland. Run: hyprctl reload"
fi

echo "Omarchy Workspace Switcher installed successfully."
