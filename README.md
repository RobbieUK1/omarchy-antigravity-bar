# Antigravity Top Bar Icon (`io.github.robbieuk1.antigravity`)

### One-Line Installer

```bash
omarchy plugin add https://github.com/RobbieUK1/omarchy-antigravity-bar.git --enable --yes
```

---

An [Omarchy](https://omarchy.org/) shell bar-widget plugin that adds the Antigravity icon to the end of the right section of your top bar for one-click access to the Antigravity desktop client (`/usr/bin/antigravity`), with live quota usage on hover and right-click.

![Antigravity Top Bar Plugin Preview](preview.png)

## Features

- **Transparent rainbow Antigravity icon** rendered cleanly on dark, light, or glassy Omarchy bars (`BarIconButton`).
- **Default placement:** Installs at the end of the **right** bar section (`defaultSection: "right"`).
- **Left-click — Smart focus-or-launch:**
  - If Antigravity is already open in Hyprland, clicking focuses it (pulling it out of a `special:` workspace to your active workspace if hidden).
  - If Antigravity is not running, clicking launches `/usr/bin/antigravity` detached.
- **Hover tooltip — Live quota summary:** Displays remaining 5-hour and weekly quotas for Gemini and Claude/GPT model groups (auto-refreshes every 5 minutes via `agy usage --json`).
- **Right-click — Themed usage popup:** Opens a dropdown card matching your active Omarchy theme with color-coded progress bars, model breakdowns, live reset countdowns, a manual refresh button (`↻`), and an **Open ↗** button.
- **Middle-click:** Triggers an immediate background quota refresh.

## Dependencies

- **Omarchy** shell (Quickshell) & **Hyprland** (`hyprctl`)
- **Python 3** (included with Omarchy)
- **Antigravity desktop client** (`/usr/bin/antigravity`)
- **`agy` CLI** signed in (`agy login` or running `agy`) for live quota usage via `agy usage --json`

## What It Writes

Installing via `omarchy plugin add` creates only the plugin folder at `~/.config/omarchy/plugins/io.github.robbieuk1.antigravity` and registers the widget in `~/.config/omarchy/shell.json`. The plugin makes no background changes to user configuration files and requires no elevated privileges.

## Moving the Icon

```bash
# Move to the left section
omarchy bar move io.github.robbieuk1.antigravity --section left

# Place right after another widget
omarchy bar move io.github.robbieuk1.antigravity --after omarchy.clock
```

## Removal

```bash
omarchy plugin remove io.github.robbieuk1.antigravity --yes
```

## License

[MIT](LICENSE)
