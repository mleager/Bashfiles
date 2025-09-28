# My IP
alias my-ip='curl ifconfig.me --ipv4'

# Change Directory
alias ..='cd ..'
alias ...='cd ../..'

# Edit Aliases
alias aliases='nv ~/.bash_aliases'

# Ansible Vault
alias ave='ansible-vault encrypt'
alias avd='ansible-vault decrypt'
alias avv='ansible-vault view'

# Ruby
alias bundle='bundle3.2'

# Replaces 'cat'
alias c='batcat -P'
alias cc='batcat -p -P'

alias cl='clear'

# Disk Usage
alias ds='du -sh'
alias da='du -ah -d1'
alias dd='du -h -d1'

# Find
alias fd="fdfind"
alias fdf="fdfind -t f"
alias fdd="fdfind -t d"

# Ollama - gemma3:12b
alias gemma='ollama run gemma3:12b'

# Modify FZF | 'ff' for find local files | 'ffd' for find local directories | 'ffa' for find all directories
# Can be moved to .bashrc or can modify /usr/share/doc/fzf/examples/key-bindings.bash directly
# alias ff='fzf --preview '\''batcat --style=numbers --color=always {}'\'''
# alias ffa='selected=$(fdfind -t d . $HOME --hidden --absolute-path 2>/dev/null | fzf --no-preview); [ -n "$selected" ] && cd "$selected"'
# alias ffd='selected=$(fdfind -t d . . --hidden --absolute-path 2>/dev/null | fzf --no-preview); [ -n "$selected" ] && cd "$selected"'

# Superfile
alias fm='spf'

# Git
# alias ga='git add'
# alias gcm='git commit -m'
# alias gcam='git commit -am'
# alias gb='git checkout'
# alias gbb='git checkout -b'
# alias gs='git status'

# Neovim
alias nv='/opt/nvim-linux64/bin/nvim'
# alias nf='nv $(fzf --preview '\''batcat --style=numbers --color=always {}'\'')'
# alias nf='nv $(ff)'

# Re-run command with sudo
alias plz='sudo $(history -p !!)'

# Show Ports
alias ports='sudo lsof -i -P | grep LISTEN'
alias portsall='sudo lsof -i -P'

# Python
alias py='python3'

# Show LLM Models and Pricing
alias models='c ~/Coding/AI/models.md'
alias quants='c ~/Coding/AI/quant.md'

# Show Directories
alias t='tree -L 1'
alias ta='tree -L 1 -a'
alias tr='tree -L 2'
alias tra='tree -L 2 -a'
alias tre='tree -L 3'
alias trea='tree -L 3 -a'
alias tree='tree -L 4'

# Unarchive
alias untar='tar -zxvf'

# VMs
alias vgs='vagrant global-status'
alias vbls='vboxmanage list vms'

# OLD ALIASES
# -----------
# alias nv='/opt/nvim-linux64/bin/nvim'
# alias du='du -sh'
# alias plz='sudo $(history -p !!)'
# alias untar='tar -zxvf'
# alias vgs='vagrant global-status'
# # alias lsvm='vagrant global-status'
# alias vbls='vboxmanage list vms'
# alias tr='tree -L 2'
# alias tre='tree -L 2 -a'
# alias fm='spf'
# alias avv='ansible-vault view'
# alias ave='ansible-vault encrypt'
# alias ports='lsof -i -P -n | grep LISTEN'
# alias portsall='lsof -i -P'
# alias cat='batcat'
# alias catp='batcat --plain'
# alias bc='batcat'
# alias bcp='batcat --plain'
# alias docker-ls='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'

