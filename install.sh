#!/usr/bin/env bash
set -euo pipefail

THEME_NAME="romer-command-dark"
THEME_FILE="${THEME_NAME}.yaml"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="${SCRIPT_DIR}/${THEME_FILE}"
ACTIVATE=0
HERMES_HOME="${HERMES_HOME:-${HOME}/.hermes}"

usage() {
  cat <<'EOF'
Install the Romer Command Dark Hermes dashboard theme.

Usage:
  bash install.sh [--activate] [--hermes-home PATH]

Options:
  --activate           Set dashboard.theme=romer-command-dark after copying the file
  --hermes-home PATH   Override Hermes home directory (default: $HERMES_HOME or ~/.hermes)
  -h, --help           Show this help text
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --activate)
      ACTIVATE=1
      shift
      ;;
    --hermes-home)
      [[ $# -ge 2 ]] || { echo "error: --hermes-home requires a path" >&2; exit 1; }
      HERMES_HOME="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "$SOURCE_FILE" ]]; then
  echo "error: theme file not found: $SOURCE_FILE" >&2
  exit 1
fi

THEMES_DIR="${HERMES_HOME}/dashboard-themes"
TARGET_FILE="${THEMES_DIR}/${THEME_FILE}"
mkdir -p "$THEMES_DIR"
cp "$SOURCE_FILE" "$TARGET_FILE"

echo "Installed theme file: $TARGET_FILE"

if [[ "$ACTIVATE" -eq 1 ]]; then
  if command -v hermes >/dev/null 2>&1; then
    hermes config set dashboard.theme "$THEME_NAME"
    echo "Activated dashboard theme: $THEME_NAME"
  else
    echo "warning: hermes CLI not found; theme copied but not activated" >&2
    echo "Run this manually once Hermes CLI is available:" >&2
    echo "  hermes config set dashboard.theme $THEME_NAME" >&2
  fi
else
  echo "Theme copied. Activate it from the dashboard theme switcher or run:"
  echo "  hermes config set dashboard.theme $THEME_NAME"
fi
