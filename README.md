# Romer Command Dark

A custom Hermes dashboard theme inspired by the Romer command-dashboard aesthetic: near-black canvas, cool off-white typography, indigo primary accents, cyan secondary signals, amber warnings, thin borders, and restrained glass panels.

## Files

- `romer-command-dark.yaml` — the Hermes dashboard theme
- `code.html` — source design reference used to derive the theme
- `screen.png` — visual reference image

## Install

Copy the theme into your Hermes dashboard themes directory:

```bash
mkdir -p ~/.hermes/dashboard-themes
cp romer-command-dark.yaml ~/.hermes/dashboard-themes/
```

Then activate it in the dashboard theme switcher, or set it via config:

```bash
hermes config set dashboard.theme romer-command-dark
```

Refresh the dashboard after changing the theme.

## Theme characteristics

- Near-black dashboard background
- Compact layout density
- Manrope display font + Inter body font
- Indigo, cyan, amber, and lime signal accents
- Thin borders and subtle inset highlights
- Restrained glass-like popovers and overlays
- General-purpose custom CSS for cards, buttons, forms, tables, focus states, and scrollbars

## Notes

This is a theme-only implementation. It recreates the visual system of the reference rather than the full custom dashboard layout shown in the mockup.
