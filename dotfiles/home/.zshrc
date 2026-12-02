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
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_DUPS HIST_IGNORE_SPACE
setopt INC_APPEND_HISTORY      # append history on every command (replaces PROMPT_COMMAND)
setopt AUTO_CD                 # shopt -s autocd

# Additional completions (zsh-completions) — must be before compinit
fpath=(/usr/share/zsh/vendor-completions $fpath)

# Completion
autoload -Uz compinit
compinit
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # completion-ignore-case
zstyle ':completion:*' show-all all                          # show-all-if-ambiguous

# Ensure Tab triggers completion (safety net)
bindkey '^I' complete-word

# Syntax highlighting & autosuggestions
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_STYLES[default]='none'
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
source /usr/share/doc/pkgfile/command-not-found.zsh

# Setup and source fzf (before atuin so atuin can override Ctrl+R)
eval "$(fzf --zsh)"

# fzf defaults: consistent styling + fd as file search
export FZF_DEFAULT_OPTS="--layout=reverse --border --preview-window=wrap"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'

# Ctrl+T: file picker with bat preview
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always {}'"

# Alt+C: directory picker with eza preview
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
export FZF_ALT_C_OPTS="--preview 'eza -la --icons=auto {}'"

# Shell history & navigation (after fzf so atuin's Ctrl+R takes precedence)
eval "$(atuin init zsh)"
eval "$(zoxide init zsh)"

# Home/End keys
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line

# Ctrl+Left / Ctrl+Right — word-by-word navigation
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# kitty shell integration
if test -n "$KITTY_INSTALLATION_DIR" -a -e "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh"; then source "$KITTY_INSTALLATION_DIR/shell-integration/zsh/kitty.zsh"; fi

# PATH (prepend user-local bin so it takes priority over system)
export PATH="$HOME/.local/bin:$PATH"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
