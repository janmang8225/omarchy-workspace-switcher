
# Omarchy Workspace Switcher

![Repository Views](https://visitor-badge.laobi.icu/badge?page_id=janmang8225.omarchy-workspace-switcher)

**Access and manage more than 9 workspaces in Omarchy.**

Want to use workspace 10, 11, 12, or even higher in Omarchy?

This project lets you enter a workspace number directly instead of relying only on the default number-key shortcuts.

You can:
- Switch to any positive numbered workspace.
- Move windows to another workspace.
- Move windows without leaving your current workspace.
- Access workspace numbers beyond 9.

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Super + /` | Enter a number and switch to that workspace |
| `Super + Shift + /` | Move the focused window and switch to its destination |
| `Super + Shift + Alt + /` | Move the focused window without switching |

### Example

Want to open workspace 15?

1. Press `Super + /`.
2. Enter `15`.
3. Press Enter.

You will switch to workspace 15.

## Compatibility

- **Designed for Omarchy 4.6**, based on the Omarchy 4.6.1-1 configuration.
- Omarchy 4.5 compatibility has not been verified.
- Uses Hyprland's Lua-based dispatch interface.
- Requires `hyprctl` and Omarchy's `omarchy-menu-input`.

This project has not been independently tested on a clean installation. Please report compatibility issues with your Omarchy version.

## Installation

### 1. Download the project

Open your terminal and run:

```bash
git clone https://github.com/janmang8225/omarchy-workspace-switcher.git
```

Enter the project folder:

```bash
cd omarchy-workspace-switcher
```

### 2. Install the script

Run:

```bash
./install.sh
```

The script will be installed at:

```text
~/.local/bin/omarchy-workspace-prompt
```

### 3. Add the keyboard shortcuts

Open your existing Omarchy user bindings file.

Copy the entire contents of:

```text
config/bindings.lua
```

Paste it into your existing bindings file.

**Important:** Add the code to your existing Omarchy bindings configuration. Do not create a separate bindings file just for this project.

### 4. Reload Hyprland

Run:

```bash
hyprctl reload
```

Installation is complete!

## How to Use

### Switch workspaces

Press `Super + /`, enter the workspace number, and press Enter.

### Move a window and follow it

Focus a window, press `Super + Shift + /`, enter the destination number, and press Enter.

You will move the window and switch to its destination workspace.

### Move a window silently

Focus a window, press `Super + Shift + Alt + /`, enter the destination number, and press Enter.

The window moves, but you remain on your current workspace.

Only positive whole numbers are accepted. The script accepts workspace numbers up to 2147483647.

## Optional: Fix Workspace 10 Showing as 0

Some custom workspace indicators may display workspace 10 as `0`.

This is a separate display issue. It does not prevent you from accessing workspace 10.

If your indicator uses the same label function, follow the instructions in:

```text
patches/workspace-indicator/README.md
```

The fix changes the label so workspace 10 displays as `10`.

This step is optional and does not affect the workspace switcher.

## Uninstallation

### 1. Remove the installed script

Run this from the project folder:

```bash
./uninstall.sh
```

### 2. Remove the keyboard shortcuts

Open your existing Omarchy bindings file.

Remove the three `o.bind(...)` lines and their corresponding `hl.unbind(...)` lines that you added during installation.

### 3. Reload Hyprland

Run:

```bash
hyprctl reload
```

The workspace switcher is now removed.

The optional workspace indicator fix is separate. Restore the original label function if you also want to undo that change.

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

## How It Works

The script opens Omarchy's input prompt and reads the workspace number.

It then uses Hyprland's dispatch interface:

- `hl.dsp.focus()` switches to a workspace.
- `hl.dsp.window.move({ follow = true })` moves a window and follows it.
- `hl.dsp.window.move({ follow = false })` moves a window without switching.

The project does not need you to create workspaces in advance. Entering a valid unused numeric workspace ID opens it.

## Search Keywords

Omarchy workspace switcher, Omarchy more than 9 workspaces, Omarchy more than 10 workspaces, how to access workspace 10 in Omarchy, how to use workspace 11 in Omarchy, Omarchy workspace 12, switch to higher numbered workspaces, Omarchy numbered workspaces, Hyprland workspace number prompt, move windows between workspaces in Omarchy.

## References

- [Omarchy GitHub](https://github.com/omacom/omarchy)
- [Omarchy Hotkeys Manual](https://omarchy.org/manual/hotkeys/)
- [Hyprland Dispatchers](https://wiki.hypr.land/0.54.0/configuring/dispatchers/)

## License

MIT License. See [LICENSE](LICENSE).
