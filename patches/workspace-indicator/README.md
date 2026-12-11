
# Workspace Indicator Fix

This is an optional fix for a custom workspace indicator that displays workspace 10 as `0` instead of `10`.

It is not required for the workspace switcher to work.

## Find the file

Find your custom `WorkspacesModel.js` file.

Look for this function:

```js
function label(id) { return id === 10 ? "0" : String(id) }
```

Replace it with:

```js
function label(id) { return String(id) }
```

## Reload Quickshell

Save the file and run:

```bash
omarchy-restart-shell
```

Workspace 10 should now display as `10`.

**Important:** This fix applies to indicators using the same label function. Your file location and implementation may differ.
