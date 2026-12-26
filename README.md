# Antigravity Top Bar Icon (`robbie.antigravity`)

### One-Line Installer

```bash
omarchy plugin add https://github.com/RobbieUK1/omarchy-antigravity-bar.git --enable --yes
```

*(Alternative manual clone + install: `git clone https://github.com/RobbieUK1/omarchy-antigravity-bar.git /tmp/omarchy-antigravity-bar && /tmp/omarchy-antigravity-bar/install.sh && rm -rf /tmp/omarchy-antigravity-bar`)*

---

An [Omarchy](https://omarchy.org/) shell bar-widget plugin that adds the Antigravity icon to your top bar for one-click access to the Antigravity desktop client (`/usr/bin/antigravity`).

## Features

- **Official Antigravity icon** rendered cleanly in the Omarchy top bar (`BarIconButton`) with an `"Open Antigravity"` tooltip.
- **Smart focus-or-launch:**
  - If Antigravity is already open in Hyprland, clicking focuses it (pulling it out of a `special:` workspace to your active workspace if hidden).
  - If Antigravity is not running, clicking launches `/usr/bin/antigravity` detached.
- **Native Omarchy plugin:** Works with `omarchy bar move`, `omarchy plugin update`, and `omarchy plugin remove`.

## Managing Placement

Move the icon anywhere on the bar after installation:

```bash
# Example: place right after another widget
omarchy bar move robbie.antigravity --after robbie.stella

# Example: move to the right section
omarchy bar move robbie.antigravity --section right --index 0
```

## Uninstall

```bash
omarchy plugin remove robbie.antigravity --yes
```
