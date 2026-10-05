# Minimal replacement for the oh-my-zsh defaults this setup relies on.

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt extended_history hist_expire_dups_first hist_ignore_dups hist_ignore_space hist_verify share_history

# Colours
eval "$(dircolors -b)"
alias ls='ls --color=tty'
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'
alias grep='grep --color=auto'

# Completion (case-sensitive by default)
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Directories
setopt auto_cd auto_pushd pushd_ignore_dups pushdminus
alias -- -='cd -'
for i in {1..9}; do alias $i="cd -$i"; done; unset i

# Misc
setopt interactive_comments long_list_jobs

# Key bindings (normal and application keypad mode)
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line
bindkey '^[OH' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[OF' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
# Keypad in application mode
bindkey '^[OM' accept-line
bindkey -s '^[Oo' '/'
bindkey -s '^[Oj' '*'
bindkey -s '^[Om' '-'
bindkey -s '^[Ok' '+'

# Terminal title: user@host: dir, or the running command
autoload -Uz add-zsh-hook
_title_precmd() { print -Pn "\e]0;%n@%m: %~\a" }
_title_preexec() { print -n "\e]0;${1//[[:cntrl:]]/}\a" }
add-zsh-hook precmd _title_precmd
add-zsh-hook preexec _title_preexec
