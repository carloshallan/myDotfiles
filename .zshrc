# Baseado no myDotfiles; antigen, autojump e enhancd trocados por
# pacotes do sistema + zoxide + fzf.
typeset -U path
path=("$HOME/.local/bin" "$HOME/.cargo/bin" $path)

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="spaceship"
zstyle ':omz:update' mode reminder
plugins=(git pip command-not-found)
source "$ZSH/oh-my-zsh.sh"

export EDITOR=nvim VISUAL=nvim

# Node (nvm)
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# z <pasta> pula para pastas visitadas; zi escolhe numa lista
eval "$(zoxide init zsh)"
# Ctrl+R histórico, Ctrl+T arquivos, Alt+C pastas
source <(fzf --zsh)

alias edit="nvim"
alias vim="nvim"
alias n="nvim"
alias t="tmux"
alias g="git"

source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# precisa ser o último
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
