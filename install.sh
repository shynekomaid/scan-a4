#!/usr/bin/env bash
# Створює симлінки scan-tui, scan-a4 і scan-fix у ~/.local/bin.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN="${BIN:-$HOME/.local/bin}"
mkdir -p "$BIN"

for s in scan-tui scan-a4 scan-fix; do
  ln -sfn "$SRC/$s" "$BIN/$s"
  echo "→ $BIN/$s"
done

for cmd in scanimage img2pdf magick gum pdfimages; do
  command -v "$cmd" >/dev/null || echo "Увага: немає '$cmd' (див. README)."
done
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Увага: $BIN немає в PATH." ;; esac
