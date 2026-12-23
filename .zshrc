# Git branch for zsh prompt
# https://gist.github.com/chrisnolet/d3582cd63eb3d7b4fcb4d5975fd91d04
autoload -Uz compinit && compinit
autoload -Uz add-zsh-hook
autoload -Uz vcs_info

add-zsh-hook precmd vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
setopt PROMPT_SUBST

# Plain prompt: + for staged, * for unstaged, ? for untracked changes.
function +vi-git-status() {
    local symbols="${hook_com[staged]}${hook_com[unstaged]}"
    if [[ -n $(git -C "${hook_com[base]}" ls-files --others --exclude-standard --directory --no-empty-directory 2>/dev/null) ]]; then
        symbols+='?'
    fi
    hook_com[misc]=${symbols:+" $symbols"}
    return 0
}
zstyle ':vcs_info:git*+set-message:*' hooks git-status
zstyle ':vcs_info:*' formats " (%b%m)"
zstyle ':vcs_info:*' actionformats " (%b%m) %a"
zstyle ':vcs_info:*' stagedstr "+"
zstyle ':vcs_info:*' unstagedstr "*"
export PROMPT='%n:[%1~]$vcs_info_msg_0_ %# '

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

export PATH="$HOME/.local/bin:$PATH"
export VISUAL="vi"
export EDITOR="vi"
export DISABLE_TELEMETRY=1

# Large history capacity
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$HOME/.zsh_history"

# Ignore commands starting with a space
setopt HIST_IGNORE_SPACE

# Remove older duplicate history entries
setopt HIST_IGNORE_ALL_DUPS

# Skip duplicate entries during history search
setopt HIST_FIND_NO_DUPS

# Remove duplicate entries when saving history
setopt HIST_SAVE_NO_DUPS

# Expire duplicate entries first
setopt HIST_EXPIRE_DUPS_FIRST

# Share history across terminal sessions
setopt SHARE_HISTORY

# Store timestamps and command duration
setopt EXTENDED_HISTORY

# Exclude frequently used, low-value commands
HISTORY_IGNORE='(vi|vi *|vim|vim *|cd|cd *|ls|ls *|ll|ll *|la|pwd|clear|exit|history|history *|rm|rm *)'

# Disable software flow control
[[ -t 0 ]] && stty -ixon

# Enable incremental history search
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward

# mise
# https://github.com/jdx/mise
if command -v mise >/dev/null 2>&1; then eval "$(command mise activate zsh)"; fi

# worktrunk
# https://github.com/max-sixty/worktrunk
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
