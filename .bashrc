# ~/.bashrc

# Source global bashrc if it exists
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# --- Environment Variables ---
export EDITOR=vim
export LC_ALL=en_US.UTF-8
export LC_CTYPE=en_US.UTF-8

# Add local bin directories to PATH
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# Modern pip cache is handled automatically, but you can set this if you want
# export PIP_CACHE_DIR=~/.cache/pip

# --- SSH Agent Management ---
# Instead of starting a new agent every time, try to use an existing one
if [ -z "$SSH_AUTH_SOCK" ]; then
    # Try to find an existing socket using your script's logic
    _agent_socket=$(find /tmp/ssh-* -user $(whoami) -name "agent*" -printf '%T@ %p\n' 2>/dev/null | sort -k 1nr | head -n 1 | cut -d' ' -f2-)
    if [ -n "$_agent_socket" ]; then
        export SSH_AUTH_SOCK="$_agent_socket"
    else
        # If no agent is found, start a new one (optional - some prefer to do this manually)
        eval $(ssh-agent -s) > /dev/null
        ssh-add 2>/dev/null
    fi
fi

# --- Git Prompt & Completion ---
# Look for git completion/prompt in common locations
_git_files=(
    "/usr/share/git-core/contrib/completion/git-prompt.sh"
    "/usr/local/share/git-core/contrib/completion/git-prompt.sh"
    "$HOME/shellstuff/git/git-prompt.sh"
    "/usr/share/git-core/contrib/completion/git-completion.bash"
    "/usr/local/share/git-core/contrib/completion/git-completion.bash"
    "$HOME/shellstuff/git/git-completion.bash"
)

for f in "${_git_files[@]}"; do
    [ -f "$f" ] && . "$f"
done

# --- Prompt Configuration ---
# Large, colorful, and includes git branch
# [Host Time]
# User Path (Branch)
# $
export GIT_PS1_SHOWDIRTYSTATE=1
export PS1='[\[\033[1;30m\]\H \@\[\033[0m\]]\n\[\033[1;32m\]\u\[\033[0m\] \[\033[1;36m\]\w\[\033[0m\] \[\033[0;33m\]$(__git_ps1 "(%s)")\[\033[0m\]\n$ '

# --- History Tweaks ---
# Append to history instead of overwriting
shopt -s histappend
# Huge history size
export HISTSIZE=50000
export HISTFILESIZE=100000
# Don't record duplicate lines or lines starting with space
export HISTCONTROL=ignoreboth
# Save history after every command
PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# --- Aliases ---
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Modern tool replacements (if available)
if command -v eza >/dev/null 2>&1; then
    alias ls='eza --group-directories-first'
    alias ll='eza -alF --group-directories-first'
    alias lt='eza -T' # Tree view
fi

if command -v bat >/dev/null 2>&1; then
    alias cat='bat --paging=never'
fi

if command -v batcat >/dev/null 2>&1; then # Ubuntu/Debian name
    alias cat='batcat --paging=never'
fi

if command -v rg >/dev/null 2>&1; then
    alias grep='rg'
fi

if command -v fd >/dev/null 2>&1 || command -v fdfind >/dev/null 2>&1; then
    alias find='fd'
fi

# Tmux alias to use your new config
alias t='tmux -f ~/shellstuff/.tmux.conf'

# --- Bash Completion ---
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Pip bash completion
if command -v pip >/dev/null 2>&1; then
    _pip_completion() {
        COMPREPLY=( $( COMP_WORDS="${COMP_WORDS[*]}" \
                       COMP_CWORD=$COMP_CWORD \
                       PIP_AUTO_COMPLETE=1 $1 ) )
    }
    complete -o default -F _pip_completion pip
fi

# Virtualenvwrapper (if installed)
if command -v virtualenvwrapper.sh >/dev/null 2>&1; then
    . $(command -v virtualenvwrapper.sh)
fi

# --- Window Title Management ---
if [[ "$PS1" && "$TERM" =~ ^(xterm|screen|tmux) ]]; then
    PROMPT_COMMAND='printf "\033]0;(%s) %s\007" "${USER}" "${PWD/#$HOME/~}"'
fi

# Stop that. (Keeping your preference)
unset command_not_found_handle
