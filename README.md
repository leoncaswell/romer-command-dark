# Romer Command Dark

Romer Command Dark is a custom Hermes dashboard theme inspired by a premium command-center aesthetic: near-black surfaces, cool off-white typography, indigo primary accents, cyan signal highlights, amber warnings, compact density, and restrained glass panels.

## Preview

Reference mockup used to derive the theme:

![Romer Command Dark reference preview](./screen.png)

## What this repo contains

- `romer-command-dark.yaml` — the Hermes dashboard theme file
- `install.sh` — installs the theme into your local Hermes dashboard theme directory
- `screen.png` — visual reference used for the theme direction
- `code.html` — source design reference used to extract palette, typography, and surface treatment

## Theme highlights

- Near-black dashboard canvas
- Compact layout density for a tighter command-dashboard feel
- Manrope display font + Inter body font
- Indigo, cyan, amber, and lime signal accents
- Thin borders and subtle inset highlights
- Restrained glass-like popovers and overlays
- General-purpose custom CSS for cards, buttons, forms, tables, focus states, and scrollbars
- Theme-only implementation: no dashboard plugin required

## Quick install

```bash
curl -fsSL https://raw.githubusercontent.com/leoncaswell/romer-command-dark/main/install.sh | bash
```

## Local install

From a local checkout:

```bash
cd romer-command-dark
bash install.sh
```

By default the installer:
- copies `romer-command-dark.yaml` into `~/.hermes/dashboard-themes/`
- leaves your currently active dashboard theme unchanged

To install and immediately make it the active dashboard theme:

```bash
bash install.sh --activate
```

To install somewhere other than the default Hermes home:

```bash
bash install.sh --hermes-home /path/to/.hermes
```

## Manual install

```bash
mkdir -p ~/.hermes/dashboard-themes
cp romer-command-dark.yaml ~/.hermes/dashboard-themes/
```

Then either:

1. Refresh the Hermes dashboard and select `Romer Command Dark` from the theme switcher, or
2. Activate it via config:

```bash
hermes config set dashboard.theme romer-command-dark
```

## Requirements

- Hermes dashboard theme support
- A Hermes home directory, typically `~/.hermes`
- `bash` for the installer
- Optional: `hermes` CLI if you want `--activate` to update config directly

## Design notes

This project recreates the visual system of the reference rather than its exact page composition. A Hermes theme can faithfully express the palette, typography, border treatment, density, surface styling, and general chrome, but not the full custom landing-page layout from the mockup without a companion dashboard plugin.

## Repository

GitHub: https://github.com/leoncaswell/romer-command-dark
