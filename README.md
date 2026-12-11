# Omarchy Workspace Switcher

![Repository Views](https://visitor-badge.laobi.icu/badge?page_id=janmang8225.omarchy-workspace-switcher)

**Access and manage workspaces beyond Omarchy's default number-key shortcuts.**

Omarchy Workspace Switcher lets you navigate to any positive numbered workspace by entering its ID directly. It also provides quick ways to move windows between workspaces, with or without switching to the destination.

## Features

- **Direct workspace navigation** — switch to any numbered workspace.
- **Move and follow** — move the focused window and switch to its destination.
- **Move silently** — move a window while staying on your current workspace.
- **Extended workspace IDs** — access workspace 10, 11, 12, and beyond.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Super + /` | Enter a workspace number and switch to it |
| `Super + Shift + /` | Move the focused window and follow it |
| `Super + Shift + Alt + /` | Move the focused window without switching |

### Example

To switch to workspace `15`:

1. Press `Super + /`.
2. Enter `15`.
3. Press `Enter`.

You're now on workspace 15.

## Installation

### Requirements

- Omarchy 4.6 (based on configuration version 4.6.1-1)
- Git
- `hyprctl`
- Omarchy's `omarchy-menu-input`

### Install

Clone the repository:

```bash
git clone https://github.com/janmang8225/omarchy-workspace-switcher.git
cd omarchy-workspace-switcher
```

Run the installer:

```bash
./install.sh
```

The installer automatically:

- Installs the workspace prompt script to `~/.local/bin/omarchy-workspace-prompt`.
- Adds all three keyboard shortcuts to your Omarchy bindings.
- Creates a backup before modifying the bindings.
- Reloads Hyprland to apply the changes.

**Installation complete.** No manual configuration is required.

Running the installer again will not add duplicate shortcuts.

## Usage

### Switch to a workspace

Press `Super + /`, enter the workspace number, and press `Enter`.

### Move a window and switch to its destination

Focus a window, press `Super + Shift + /`, enter the destination workspace, and press `Enter`.

### Move a window without switching

Focus a window, press `Super + Shift + Alt + /`, enter the destination workspace, and press `Enter`.

**Input validation:** Only positive whole numbers are accepted. The maximum supported workspace ID is `2147483647`.

## Compatibility

| Component | Support |
|---|---|
| Omarchy 4.6 | Designed for |
| Omarchy 4.6.1-1 | Configuration reference |
| Omarchy 4.5 | Not verified |
| Hyprland | Lua-based dispatch interface |

This project has not been independently tested on a clean installation. Compatibility issues and bug reports are welcome.

## Optional: Workspace 10 Display Fix

Some custom workspace indicators display workspace `10` as `0`. This is a separate display issue and does not affect workspace navigation.

If your indicator has this issue, see:

```text
patches/workspace-indicator/README.md
```

The optional patch changes the workspace label function so workspace `10` displays correctly as `10`.

This fix is independent of the workspace switcher.

## Uninstallation

From the cloned repository, run:

```bash
./uninstall.sh
```

Then remove the three shortcut bindings and their corresponding `hl.unbind(...)` entries from your Omarchy bindings file.

Reload Hyprland:

```bash
hyprctl reload
```

The installed prompt script and workspace-switcher bindings are now removed. If you applied the optional indicator patch, restore its original label function separately.

## Project Structure

```text
omarchy-workspace-switcher/
├── scripts/
│   └── omarchy-workspace-prompt
├── config/
│   └── bindings.lua
├── patches/
│   └── workspace-indicator/
│       ├── README.md
│       └── WorkspacesModel.js.patch
├── install.sh
├── uninstall.sh
├── LICENSE
└── README.md
```

## Implementation

The workspace prompt uses Omarchy's `omarchy-menu-input` to collect a workspace ID and Hyprland's Lua-based dispatch interface to perform the requested action.

| Operation | Dispatch |
|---|---|
| Switch workspace | `hl.dsp.focus()` |
| Move window and follow | `hl.dsp.window.move({ follow = true })` |
| Move window silently | `hl.dsp.window.move({ follow = false })` |

Workspaces do not need to be created in advance. Entering an unused numeric workspace ID opens it.

## References

- [Omarchy](https://github.com/omacom/omarchy)
- [Omarchy Hotkeys Manual](https://omarchy.org/manual/hotkeys/)
- [Hyprland Dispatchers](https://wiki.hypr.land/0.54.0/configuring/dispatchers/)

## License

Released under the [MIT License](LICENSE).