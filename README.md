# dotfiles — Arch Linux Desktop

**Current stack:** Umbriel + Noctalia v5 suite + Luciole + greetd

## What's installed

| Layer | Component | Purpose |
|-------|-----------|---------|
| Compositor | **Umbriel** | Scrolling layout, TOML config |
| Shell | **Noctalia v5** | Bar, launcher, notifications, clipboard, lock screen, media, wallpaper picker |
| Greeter | **greetd + noctalia-greeter** | Login screen with appearance sync from desktop |
| Terminal | **Kitty** | Dropdown terminal (`kitty_drop` scratchpad) |
| File manager | **Luciole** | Native Noctalia suite file manager |
| Editor | **Neovim 0.12+** | lazy.nvim + snacks.nvim + conform.nvim (minimal, no distro bloat) |
| Shell | **Zsh + powerlevel10k** | atuin history search, fzf previews, fd/zoxide/delta/eza/bat |

## Quick install on a fresh Arch laptop

```bash
# 1. Install base system (Arch Linux with SSH access)
# 2. Clone this repo
git clone git@github.com:amccollister/dotfiles.git 
cd dotfiles

# 3. Run the installer (installs packages + stows configs)
./install.sh

# 4. Reboot — greetd login screen should appear with Noctalia theme
reboot
```

## Manual install steps

### Packages

All packages are from Arch repos (no AUR needed for core stack):

```bash
pacman -S --needed - <(grep -v '^#' packages | grep -v '^$')
```

AUR helpers (yay/paru) are optional — the installer will prompt if you have any.

### Post-install setup

1. **Clipboard persistence** uses file-based storage (`~/.local/state/noctalia/storage.key`)
2. **greetd** is enabled by the installer — reboot to see the greeter
3. **Noctalia config** lives in `~/.config/noctalia/` (TOML, hot-reload on change)
4. **Umbriel config** lives in `~/.config/umbriel/config.toml`
5. **Neovim** will install plugins on first launch (`:Lazy sync`)

### Customizing

- Bar widgets / appearance → `~/.config/noctalia/` (TOML, hot-reload) or middle-click any widget to edit visually
- Machine-specific overrides (monitor names, wallpaper paths, lockscreen layout) → `~/.config/noctalia/local.toml` (gitignored — edit per machine)
- Umbriel keybinds/layout → `~/.config/umbriel/config.toml`
- Zsh prompt/tools → `~/.zshrc` (stowed from `dotfiles/home/.zshrc`)
- Neovim plugins → `~/.config/nvim/init.lua`

## Structure

| Directory | Purpose |
|-----------|---------|
| `dotfiles/kitty/` | Terminal emulator + scratchpad session |
| `dotfiles/luciole/` | File manager config |
| `dotfiles/nvim/` | Neovim config (lazy.nvim + snacks + conform) |
| `dotfiles/noctalia/` | Noctalia shell config (TOML, merged at runtime) |
| `dotfiles/umbriel/` | Umbriel compositor config (TOML) |

## Keybinds (Umbriel + Noctalia)

| Bind | Action |
|------|--------|
| `Super` | Main modifier / overview toggle |
| `Super + Return` | Kitty terminal |
| `Super + Tab` | Launcher panel |
| `Super + C` | Clipboard history |
| `Super + E` | Luciole file manager |
| `Super + L` | Lock screen (Noctalia PAM-based) |
| `Super + F` | Toggle maximize |
| `Super + Shift + F` | Toggle fullscreen |
| `Super + Shift + Ctrl + F` | Toggle floating |
| `Super + Escape` | Dropdown terminal (`kitty_drop`) |
| `Alt + Tab` | Window switcher (Noctalia) |

Media keys route through Noctalia for OSD display. Full list in AGENTS.md.

## Migration history

This repo tracks the migration from **Hyprland + Waybar + Rofi + SwayNC + Hyprlock** to the **Noctalia v5 suite**. All legacy tools have been removed. The `noctalia` branch was merged into `main`; Hyprland configs were deleted from the tree — recover them from git history (the commit before `fc0a05a`) if ever needed.

- `main` branch — current (fully migrated to Noctalia + Umbriel)
