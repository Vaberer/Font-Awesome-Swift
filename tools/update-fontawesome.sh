#!/usr/bin/env bash
# Download a Font Awesome Free release and regenerate the icons and fonts.
# Usage: tools/update-fontawesome.sh [version]   (default: latest release)
# Needs the GitHub CLI (gh) and python3.
set -euo pipefail
cd "$(dirname "$0")/.."
version="${1:-$(gh release view -R FortAwesome/Font-Awesome --json tagName -q .tagName)}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
gh release download "$version" -R FortAwesome/Font-Awesome -p "fontawesome-free-$version-desktop.zip" -D "$work"
unzip -q "$work/fontawesome-free-$version-desktop.zip" -d "$work"
python3 -I tools/generate.py "$work/fontawesome-free-$version-desktop"
