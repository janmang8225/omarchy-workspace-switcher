
#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"

mkdir -p "$INSTALL_DIR"

install -m 0755 \
  "$REPO_DIR/scripts/omarchy-workspace-prompt" \
  "$INSTALL_DIR/omarchy-workspace-prompt"

echo "Workspace switcher script installed."

echo
echo "Next steps:"
echo "1. Add the contents of config/bindings.lua to your existing Omarchy bindings file."
echo "2. Run: hyprctl reload"
