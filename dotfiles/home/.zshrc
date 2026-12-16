# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#
# ~/.zshrc
#

# If not running interactively, don't do anything
[[ -o interactive ]] || return

# Improve the zsh history
HISTFILE=~/.zsh_history
SAVEHIST=100000
HISTSIZE=100000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE
setopt INC_APPEND_HISTORY      # append history on every command (replaces PROMPT_COMMAND)
setopt AUTO_CD                 # shopt -s autocd

# Additional completions (zsh-completions)
fpath=(/usr/share/zsh/vendor-completions $fpath)

# Completion
autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # completion-ignore-case

# Syntax highlighting & autosuggestions
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# aliases
alias abort='sudo pacman -Qtdq | sudo pacman -Rns -'
alias vi='nvim'
alias vim='nvim'
alias ls='eza --icons=auto'
alias ll='eza -l --git --icons=auto'
alias cat='bat'
alias grep='grep --color'
alias mv='mv -i'

# prompt — p10k
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# define functions
pacfind(){ pacman -Sl | awk '{print $2($4=="" ? "" : " *")}' | fzf --multi --preview 'pacman -Si {1}' | xargs -ro sudo pacman --noconfirm -S; }
yayfind(){ yay -Sl | awk '{print $2($4=="" ? "" : " *")}' | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay --noconfirm -S; }
yeet(){ pacman -Qqt | fzf --multi --preview 'pacman -Qi {1}' | xargs -ro sudo pacman -Rns; }

# pkgfile command-not-found
[[ -f /usr/share/doc/pkgfile/command-not-found.zsh ]] && source /usr/share/doc/pkgfile/command-not-found.zsh

# Setup and source fzf (before atuin so atuin can override Ctrl+R)
eval "$(fzf --zsh)"

# fzf defaults: consistent styling + fd as file search
export FZF_DEFAULT_OPTS="--layout=reverse --border --preview-window=wrap"

# Ctrl+T: file picker with bat preview
export FZF_CTRL_T_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always {}'"

# Alt+C: directory picker with eza preview
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
export FZF_ALT_C_OPTS="--preview 'eza -la --icons=auto {}'"

# Shell history & navigation (after fzf so atuin's Ctrl+R takes precedence)
eval "$(atuin init zsh)"

# Re-bind fzf after atuin (atuin can override Ctrl+T)
bindkey '^T' fzf-file-widget
eval "$(zoxide init zsh)"

# Home/End/Delete keys
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char

# Ctrl+Left / Ctrl+Right — word-by-word navigation
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# kitty shell integration
[[ -f "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh" ]] && source "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh"

# PATH (prepend user-local bin so it takes priority over system)
export PATH="$HOME/.local/bin:$PATH"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
