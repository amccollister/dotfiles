# dotfiles

## Migration: Noctalia v5 Suite
Converting from **Hyprland + Waybar + Rofi + SwayNC + Hyprlock** to the **Noctalia v5 suite**:
- **Noctalia** — shell (bar, launcher, notifications, clipboard, lock screen, media, wallpaper picker)
- **Umbriel** — compositor (last priority; Hyprland stays until ready)
- **Luciole** — file manager (already in use)
- **Noctalia Greeter** — greetd login screen

## Setup

```bash
# Install packages from Arch repos + AUR (see packages file)
pacman -S $(cat packages | grep -v '^#' | tr '\n' ' ')
yay -S umbriel-git noctalia-greeter   # AUR packages

# Stow all dotfiles
stow -t ~ dotfiles/*
```

## Structure

| Directory | Purpose |
|-----------|---------|
| `dotfiles/hyprland/` | Hyprland compositor config (current, will be replaced by Umbriel) |
| `dotfiles/kitty/` | Terminal emulator config |
| `dotfiles/luciole/` | File manager config |
| `dotfiles/nvim/` | Neovim editor config |
| `dotfiles/sunsetr/` | Color temperature daemon (may be replaced by Noctalia nightlight) |

## Branches

- **`main`** — current Hyprland/Waybar/Rofi stack (working desktop)
- **`noctalia`** — active migration branch (this snapshot)
