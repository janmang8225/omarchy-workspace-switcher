
#!/usr/bin/env bash
set -euo pipefail

TARGET="$HOME/.local/bin/omarchy-workspace-prompt"

if [[ -f "$TARGET" ]]; then
  rm "$TARGET"
  echo "Workspace switcher script removed."
else
  echo "Workspace switcher script is not installed."
fi

echo
echo "Remove this project's bindings from your Omarchy bindings file."
echo "Then run: hyprctl reload"
