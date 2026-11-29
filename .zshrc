# =============================================================================
# 01. Powerlevel10k instant prompt
# =============================================================================
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# =============================================================================
# 02. Environment
# =============================================================================
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
bindkey -e

# =============================================================================
# 03. History
# =============================================================================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=40000
setopt SHARE_HISTORY HIST_IGNORE_SPACE HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS HIST_FIND_NO_DUPS

# =============================================================================
# 04. Zinit and theme
# =============================================================================
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [[ ! -d "$ZINIT_HOME" ]]; then
    mkdir -p "${ZINIT_HOME:h}"
    git clone https://github.com/zdharma-continuum/zinit "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"
zinit ice depth=1
zinit light romkatv/powerlevel10k
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# =============================================================================
# 05. Completion system
# =============================================================================
zinit light zsh-users/zsh-completions
autoload -Uz compinit
compinit
zinit cdreplay -q
zstyle ':completion:*' menu no
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# =============================================================================
# 06. fzf configuration and integrations
# =============================================================================
export FZF_DEFAULT_OPTS='--height=45% --layout=reverse --border=rounded --info=inline --prompt="Search > " --pointer="▸" --marker="+" --bind=ctrl-u:preview-page-up,ctrl-d:preview-page-down'

# Preview directories and text files using native macOS commands.
export FZF_CTRL_T_OPTS="--preview 'if [ -d {} ]; then ls -la {}; elif [ -f {} ]; then head -n 100 {}; fi' --preview-window=right:50%:wrap --bind=ctrl-/:toggle-preview"
export FZF_ALT_C_OPTS="--preview 'ls -la {}' --preview-window=right:50% --bind=ctrl-/:toggle-preview"
export FZF_CTRL_R_OPTS='--preview-window=hidden'

if (( $+commands[fzf] )); then
    source <(fzf --zsh)
fi
if (( $+commands[zoxide] )); then
    eval "$(zoxide init --cmd cd zsh)"
fi

# =============================================================================
# 07. Interactive completion and shell plugins
# =============================================================================
zinit light Aloxaf/fzf-tab
zstyle ':fzf-tab:*' fzf-flags --height=45% --layout=reverse --border=rounded
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -la -- "$realpath"'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls -la -- "$realpath"'
zstyle ':fzf-tab:complete:ls:*' fzf-preview 'if [[ -d "$realpath" ]]; then ls -la -- "$realpath"; elif [[ -f "$realpath" ]]; then head -n 100 -- "$realpath"; fi'
zstyle ':fzf-tab:complete:git-checkout:*' fzf-preview 'git log --oneline -15 "$word" -- 2>/dev/null'
zstyle ':fzf-tab:complete:git-switch:*' fzf-preview 'git log --oneline -15 "$word" -- 2>/dev/null'
zinit light zsh-users/zsh-autosuggestions

# =============================================================================
# 08. Aliases and interactive functions
# =============================================================================
alias ls='ls --color'

# Select a file and open it in Vim.
fv() {
    local file
    file=$(fzf --preview 'head -n 100 {}' --preview-window=right:55%:wrap) || return
    [[ -n "$file" ]] && vim -- "$file"
}

# Browse Git commit history without modifying the repository.
fgl() {
    git log --oneline --color=always | fzf --ansi --no-sort \
        --preview 'git show --color=always {1}' \
        --preview-window=right:65%:wrap
}

# Select a frequently visited directory using zoxide.
fcd() {
    local dir
    dir=$(zoxide query -l | fzf --preview 'ls -la {}' --preview-window=right:50%) || return
    [[ -n "$dir" ]] && cd -- "$dir"
}

# =============================================================================
# 09. Syntax highlighting (keep last)
# =============================================================================
zinit light zsh-users/zsh-syntax-highlighting
