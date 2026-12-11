
-- BEGIN omarchy-workspace-switcher

hl.unbind("SUPER + SLASH")
hl.unbind("SUPER + SHIFT + SLASH")
hl.unbind("SUPER + SHIFT + ALT + SLASH")
hl.unbind("SUPER + ALT + SLASH")

o.bind("SUPER + SLASH", "Go to workspace", "~/.local/bin/omarchy-workspace-prompt focus")
o.bind("SUPER + SHIFT + SLASH", "Move window to workspace", "~/.local/bin/omarchy-workspace-prompt move")
o.bind("SUPER + SHIFT + ALT + SLASH", "Move window silently to workspace", "~/.local/bin/omarchy-workspace-prompt silent")

-- END omarchy-workspace-switcher
