# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth:erasedups

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=10000
HISTFILESIZE=20000

# append to the history file, don't overwrite it
shopt -s histappend

# save multi-line commands as single entries
shopt -s cmdhist

# save history after each command
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

# add timestamps to history
export HISTTIMEFORMAT="%Y-%m-%d %H:%M:%S "

# ignore common commands
export HISTIGNORE="ls:ll:la:t:tr:cd:pwd:exit:clear:history"

# save history if terminal exits unexpectedly
trap 'history -a' EXIT

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

###############################################################################
## ------------------------------------------------------------------------- ##
##			Custom Configs & Functions			     ##
## ------------------------------------------------------------------------- ##
###############################################################################

## ---- Set New Terminal Title (works with Starship) ---- ##
function set_win_title(){
    echo -ne "\033]0;     $(basename "$PWD") \007"
    # echo -ne "\033]0;  󰗗   "$PWD" \007"
}
starship_precmd_user_func="set_win_title"

# function set_win_title(){
#     local current_dir=$(basename "$PWD")
#     local parent_dir=$(dirname "$PWD")
#
#     if [ "$parent_dir" = "/" ]; then
#         echo -ne "\033]0;     $current_dir \007"
#     else
#         parent_dir=$(basename "$parent_dir")
#         echo -ne "\033]0;     $parent_dir/$current_dir \007"
#     fi
# }
# starship_precmd_user_func="set_win_title"

## ---- NVIM PATH ---- ##
export PATH="$PATH:/opt/nvim-linux64/bin"

## ---- Declare NVIM as default Editor ---- ##
export EDITOR="nvim"
export VISUAL="nvim"
export SUDO_EDITOR="nvim"

## ---- Starship ---- ##
eval "$(starship init bash)"

## ---- Kubectl ---- ##
alias k=kubectl
complete -o default -F __start_kubectl k

## ---- Terraform ---- ##
complete -C /usr/bin/terraform terraform

## ---- AWS CLI ---- ##
complete -C /usr/local/bin/aws_completer aws

## ---- Cargo / Rust ---- ##
. "$HOME/.cargo/env"

## ---- uv for Python ---- ##
. "$HOME/.local/bin/env"

# >>>> Vagrant command completion (start)
. /opt/vagrant/embedded/gems/gems/vagrant-2.4.8/contrib/bash/completion.sh
# <<<<  Vagrant command completion (end)

## ---- Node/NPM Manager ---- ##
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

## ---- FZF ---- ##
export FZF_DEFAULT_COMMAND="fdfind --type f --max-depth=8 --hidden --exclude='.git' --exclude='node_modules'"
export FZF_DEFAULT_OPTS="--preview 'batcat --color=always {}'"

# Set up fzf key bindings and fuzzy completion - Required for current versions of fzf
source /usr/share/doc/fzf/examples/key-bindings.bash
# Only works for v.0.48+
# eval "$(fzf --bash)"

## ---- Syntax Highlighting for Man Pages ---- ##
export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
export MANROFFOPT="-c"

## -- Source Files ---- ##
for file in ~/.dotfiles/.*.sh; do
    if [[ -f "$file" ]]; then
	source "$file"
    fi
done

##############################################################################
## ------------------------------------------------------------------------ ##
##			    Custom Functions				    ##
## ------------------------------------------------------------------------ ##
##############################################################################

## ---- Remove KVM Modules for Current Session ---- ##
# There's some new interaction/error that autoloads kvm modules
# This prevents Virtualbox from running
kvm_disable() {
    sudo modprobe -r kvm_intel
    sudo modprobe -r kvm
    if [[ "$?" != 0 ]]; then
	echo "Error disabling KVM modules"
    else
	echo "KVM modules disabled"
    fi
}

kvm_enable() {
    sudo modprobe kvm
    sudo modprobe kvm_intel
    if [[ "$?" != 0 ]]; then
	echo "Error reloading KVM modules"
    else
	echo "KVM modules reloaded"
    fi
}

## ---- GetKey Script for Easy Vagrant SSH Keys ---- ##
export VM_KEY=''
getkey() {
    local output
    output=$(/usr/local/bin/getkey "$@")
    if [[ $? -eq 0 ]]; then
        eval "$output"
    else
        echo "$output" >&2
	return 1
    fi
}

# Forget this, I didn't know 'Alt-c' fzf hotkey existed...
## ---- FZF Directory-Only Navigation ---- ####
ffa() {
    local selected
    selected=$(fdfind --type d . "$HOME" --absolute-path 2>/dev/null | fzf --no-preview --reverse)
    [[ -n "$selected" ]] && cd "$selected"
}

ffd() {
    local selected
    selected=$(fdfind --type d . . --absolute-path 2>/dev/null | fzf --no-preview --reverse)
    [[ -n "$selected" ]] && cd "$selected"
}

env() {
    if [[ "$1" == "-a" ]]; then
	command env
    else
	command env | grep -v -E "(API_KEY|TOKEN|SECRET|PASSWORD|PRIVATE|_KEY=)"
    fi
}

# TODO: Figure out how to make it so 'q' or 'esc' prevents CD'ing on quit
## ---- Superfile - CD into Dir aftering Quitting ---- ##
spf() {
    os=$(uname -s)

    # Linux
    if [[ "$os" == "Linux" ]]; then
	export SPF_LAST_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/superfile/lastdir"
    fi

    command spf "$@"

    [ ! -f "$SPF_LAST_DIR" ] || {
	. "$SPF_LAST_DIR"
	rm -f -- "$SPF_LAST_DIR" > /dev/null
    }
}

## ---- Custom Formatted 'docker ls', 'docker lp', 'docker la' commands ---- ##
docker() {
    if [[ "$1" == "ls" ]]; then
        command docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.ID}}"
    elif [[ "$1" == "lp" ]]; then
	echo -e "NAMES\tPORTS"
        command docker ps --format json | jq -r '[.Names, (.Ports | split(", ") | .[0])] | @tsv'
    elif [[ "$1" == "la" ]]; then
	command docker ps -a --format 'table {{.Names}}\t{{.Status}}\t{{.Image}}'
    else
        command docker "$@"
    fi
}

## ---- Curl Cheat.sh ---- ##
cheat() {
    local topic
    local url

    if [[ "$#" -eq 0 || "$#" -gt 2 ]]; then
	echo "Usage: cheat <topic> [subtopic]"
	return 1
    fi

    topic="$1"

    if [[ "$#" -eq 2 ]]; then
	url="https://cheat.sh/$topic/$2"
    else
	url="https://cheat.sh/$topic"
    fi

    if ! curl "$url"; then
	echo "Error fetching cheat sheet for topic '$topic'"
	return 1
    fi
}
