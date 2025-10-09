# ===== POWERLEVEL10K CONFIG =====

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# ===== OH-MY-ZSH CONFIG =====

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
zstyle ':omz:update' mode auto      # update automatically without asking

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting rails ruby bundler rbenv)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
source $ZSH/oh-my-zsh.sh
export EDITOR=nvim

# ===== CORE PATH SETTINGS =====

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="/opt/nvim-linux-x86_64/bin:$PATH"
export PATH="/opt/blender/:$PATH"
export PATH="$HOME/go/bin:$PATH"

# ===== ENVIRONMENT MANAGERS =====

# --- Ruby Environment (Default) ---
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"

# --- Node Environment ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# --- Conda Control Functions ---
use_conda() {
    # Deactivate any current conda environment
    conda deactivate 2>/dev/null
    
    # Completely remove conda from PATH first
    export PATH=$(echo $PATH | tr ':' '\n' | grep -v conda | grep -v miniconda | tr '\n' ':')
    
    # Save clean PATH for later restoration
    export CLEAN_PATH=$PATH
    
    # Initialize conda properly - use the full path to avoid any issues
    source "$HOME/miniconda3/etc/profile.d/conda.sh"
    
    # Activate base environment
    conda activate base
    
    echo "✓ Conda activated. Use 'use_ruby' to switch back."
    echo "Python path: $(which python)"}

use_ruby() {
    # Deactivate conda if active
    conda deactivate 2>/dev/null
    
    # Restore clean PATH (removes conda paths)
    if [ -n "$CLEAN_PATH" ]; then
        export PATH=$CLEAN_PATH
    else
        # Fallback: remove conda paths manually
        export PATH=$(echo $PATH | tr ':' '\n' | grep -v conda | grep -v miniconda | tr '\n' ':')
    fi
    
    # Reinitialize rbenv
    eval "$(rbenv init -)"
    
    echo "✓ Ruby environment restored. Use 'use_conda' for Python work."
}

# Initialize with Ruby environment by default
use_conda

# Quick switching aliases
alias conda-env="use_conda"
alias ruby-env="use_ruby"

# ===== APPLICATION ALIASES =====

alias cursor="~/.local/bin/cursor"
alias ls='eza'
alias ll='eza -l'
alias lt='eza -T -L3'
alias rm='trash-put'
alias dtop='docker run -v /var/run/docker.sock:/var/run/docker.sock -it amir20/dtop'
alias cd='z'

# ===== SHELL OPTIONS =====

setopt correct

# ===== POWERLEVEL10K CONFIGURATION =====

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# ===== LANGUAGE SWITCHING =====
alias chinese="ibus engine pinyin"
alias english="ibus engine xkb:us::eng"

# ===== ZOXIDE =====
eval "$(zoxide init zsh)"

# ===== ZETTLEKASTEN SETUP =====
export ZK_NOTEBOOK_DIR=/home/gabriel-chin/Documents/Eumon/markdown/
