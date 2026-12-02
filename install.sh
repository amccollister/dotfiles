#!/usr/bin/env bash
# Install dotfiles on Arch/pacman-based systems
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Noctalia Suite Migration — Dotfile Installer ==="

# 1. Install packages from Arch repos (skip AUR for now)
echo ""
echo "[1/3] Installing Arch packages..."
pacman -S --needed - <(grep -v '^#' "$SCRIPT_DIR/packages" | grep -v '^$') || true

# 2. Install AUR packages (requires yay or paru)
if command -v yay &>/dev/null; then
    echo ""
    echo "[2/3] Installing AUR packages..."
    yay -S --needed $(grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# *//' | tr '\n' ' ') || true
elif command -v paru &>/dev/null; then
    echo ""
    echo "[2/3] Installing AUR packages..."
    paru -S --needed $(grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# *//' | tr '\n' ' ') || true
else
    echo ""
    echo "[2/3] ⚠ No AUR helper found. Install AUR packages manually:"
    grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# */  - /'
fi

# 3. Stow dotfiles
echo ""
echo "[3/3] Stowing dotfiles..."
stow -t ~ dotfiles/*

echo ""
echo "Done. Review ~/.config/ for any packages that need manual configuration."
