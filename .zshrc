# append
path+=('/home/aiden/.local/bin')


# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)


# ======= environment variables ========

# set default editor for yazi
export EDITOR="code"
export VISUAL="code"
export BROWSER="app.zen_browser.zen"

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
export NVM_DIR="$HOME/.nvm"
export PNPM_HOME="$HOME/.local/share/pnpm"
export FZF_CTRL_R_OPTS="--preview 'echo {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
export XDG_CONFIG_HOME="$HOME/.config"
export SCRIPTS="$HOME/scripts"

path+=($SCRIPTS)

# ======= history ======
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVESIZE=100000

setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

ZSH_THEME="powerlevel10k/powerlevel10k"


if command -v pyenv 1>/dev/null 2>&1; then
  eval "$(pyenv init --path)"
  eval "$(pyenv init -)"
  eval "$(pyenv virtualenv-init -)"
fi
# ---- end pyenv ----


# ====== plugins ========
plugins=(git zsh-autosuggestions web-search zsh-syntax-highlighting zsh-interactive-cd tmux pyenv zoxide fzf archlinux eza)

source $ZSH/oh-my-zsh.sh

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# pnpm
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# auto activate python venv
eval "$(pyenv virtualenv-init -)"
eval "$(zoxide init zsh)"


alias ff='fastfetch'
alias grep='rg'
alias find='fd'
alias cat='bat'
alias cd='z'
alias tm='tmux-session-creator'
alias sus="sudo systemctl suspend"
alias copy="wl-copy"
alias setname="niri msg action set-workspace-name"

# yazi file manager wrapper so that when i exit, my cwd is where i was last in yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/aiden/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/aiden/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/aiden/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/aiden/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

