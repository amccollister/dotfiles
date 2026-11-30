#
# ~/.zshrc
#

# If not running interactively, don't do anything
[[ -o interactive ]] || return

# Improve the zsh history
HISTFILE=~/.zsh_history
SAVEHIST=100000
HISTSIZE=100000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_DUPS HIST_IGNORE_SPACE
setopt INC_APPEND_HISTORY      # append history on every command (replaces PROMPT_COMMAND)
setopt AUTO_CD                 # shopt -s autocd
setopt CHECK_WINDOW            # shopt -s checkwinsize

# Completion
autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # completion-ignore-case
zstyle ':completion:*' show-all all                          # show-all-if-ambiguous

# (zsh has noclobber on by default — matches `set -o noclobber`)

# apply the aliases and color :)
alias abort='sudo pacman -Qtdq | sudo pacman -Rns -'
alias ls='ls --color=auto'
alias grep='grep --color'
alias mv='mv -i'

# Prompt (ported from the bash PS1)
PROMPT='%F{magenta}[%F{green}%n@%m %F{blue}%1~%F{magenta}]%f %# '

eval "$(dircolors)"

# make discord suck less
alias discord='discord --ignore-gpu-blocklist --disable-features=UseOzonePlatform --enable-features=VaapiVideoDecoder --use-gl=desktop --enable-gpu-rasterization --enable-zero-copy'

# define functions
pacfind(){ pacman -Sl | awk '{print $2($4=="" ? "" : " *")}' | fzf --multi --preview 'pacman -Si {1}' | xargs -ro sudo pacman --noconfirm -S; }
yayfind(){ yay -Sl | awk '{print $2($4=="" ? "" : " *")}' | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay --noconfirm -S; }
yeet(){ pacman -Qqt | fzf --multi --preview 'pacman -Qi {1}' | xargs -ro sudo pacman -Rns; }

# pkgfile command-not-found
source /usr/share/doc/pkgfile/command-not-found.zsh

# Source the wal theme for terminals and TTYs
(cat ~/.cache/wal/sequences &)
source ~/.cache/wal/colors-tty.sh

# Setup and source fzf
eval "$(fzf --zsh)"
export FZF_CTRL_T_COMMAND='fd . --type f -H'
export FZF_ALT_C_COMMAND='fd . --type d -H'

# Source zoxide
eval "$(zoxide init zsh)"

# BEGIN_KITTY_SHELL_INTEGRATION
if test -n "$KITTY_INSTALLATION_DIR" -a -e "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh"; then source "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh"; fi
# END_KITTY_SHELL_INTEGRATION

# PATH (from .bash_profile)
export PATH="${PATH}:$HOME/.local/bin"
