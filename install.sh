#!/usr/bin/env bash
# Install dotfiles on Arch/pacman-based systems
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=== Noctalia Suite Migration — Dotfile Installer ==="

# 1. Install packages from Arch repos (skip AUR for now)
echo ""
echo "[1/4] Installing Arch packages..."
pacman -S --needed - <(grep -v '^#' "$SCRIPT_DIR/packages" | grep -v '^$') || true

# 2. Install AUR packages (requires yay or paru)
if command -v yay &>/dev/null; then
    echo ""
    echo "[2/4] Installing AUR packages..."
    yay -S --needed $(grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# *//' | tr '\n' ' ') || true
elif command -v paru &>/dev/null; then
    echo ""
    echo "[2/4] Installing AUR packages..."
    paru -S --needed $(grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# *//' | tr '\n' ' ') || true
else
    echo ""
    echo "[2/4] ⚠ No AUR helper found. Install AUR packages manually:"
    grep '^#' "$SCRIPT_DIR/packages" | grep 'AUR' | sed 's/^# */  - /'
fi

# 3. Stow dotfiles
echo ""
echo "[3/4] Stowing dotfiles..."
stow -t ~ dotfiles/*

# 4. Configure greetd + Noctalia Greeter (requires root)
echo ""
echo "[4/4] Configuring greetd + Noctalia Greeter..."
sudo systemctl enable --now greetd
test -f /etc/greetd/config.toml || sudo tee /etc/greetd/config.toml > /dev/null << 'EOF'
default_session = {
    user = "greeter",
    command = "noctalia-greeter-session"
}
EOF
# Ensure greeter state directory exists with correct permissions
sudo install -d -o greetd -g greetd -m 0750 /var/lib/noctalia-greeter
test -f /usr/share/polkit-1/actions/*.noctalia.policy || echo "⚠ Polkit action not found — verify noctalia-greeter package is installed"
# Enable passwordless sync for current user (non-interactive, safe to re-run)
if command -v noctalia-greeter &>/dev/null; then
    USER=$(whoami)
    sudo noctalia-greeter passwordless-sync enable "$USER" 2>/dev/null || true
fi

# Set up clipboard persistence key file if it doesn't exist
if [ ! -f ~/.local/state/noctalia/storage.key ]; then
    echo "  Setting up clipboard persistence (file-based storage)..."
    mkdir -p ~/.local/state/noctalia
    head -c 32 /dev/urandom | od -A n -t x1 | tr -d ' \n' > ~/.local/state/noctalia/storage.key
    chmod 600 ~/.local/state/noctalia/storage.key
fi

echo "  greetd enabled. Reboot for greeter to take effect."
echo ""
echo "Done. Review ~/.config/ for any packages that need manual configuration."
