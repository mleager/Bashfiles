# Bash Files

Just basic Bash files for now

Nothin fancy

Will add actual configs and other settings for dotfiles later


## FZF - Addition to /usr/share/doc/fzf/examples/key-bindings.bash

Paste the sections below to make 'Alt-f' perform like 'Alt-t' except it opens the selected file in nvim  
Does it suck? Probably  
Does it work? For me yeah  

Also you need to use 'sudo' to edit it.  
Probably another sign that it shouldn't be changed...

- It's basically just copy-paste of `__fzf_select__()` with an 'if' block at the end
- I add the function after `__fzf_cd__()`
- After pasting the `__fzf_nvim__()`, make sure you add the hotkey sections to the bottom

/usr/share/doc/fzf/examples/key-bindings.bash
```bash
# Custom FZF Command and Keybinding: 'Crtl - f'
# Open selected file in neovim
# ----------------------------
__fzf_nvim__() {
  local cmd opts selected
  cmd="${FZF_CTRL_T_COMMAND:-"command find -L . -mindepth 1 \\( -path '*/.*' -o -fstype 'sysfs' -o -fstype 'devfs' -o -fstype 'devtmpfs' -o -fstype 'proc' \\) -prune \
    -o -type f -print 2> /dev/null | command cut -b3-"}"
  opts="--height ${FZF_TMUX_HEIGHT:-40%} --bind=ctrl-z:ignore --reverse --scheme=path ${FZF_DEFAULT_OPTS-} ${FZF_CTRL_T_OPTS-} +m"
  selected=$(eval "$cmd" | FZF_DEFAULT_OPTS="$opts" $(__fzfcmd) "$@")

  if [[ -n "$selected" ]]; then
    nvim "$selected"
  fi
}

## __fzf_history() {
#   ...
# }
```

Add the code shown blocks to the hotkey section at the bottom of the file
```bash
# ...
# ...

if (( BASH_VERSINFO[0] < 4 )); then
  # CTRL-T - Paste the selected file path into the command line
  # ...
  # ...

  # CTRL-R - Paste the selected command from history into the command line
  # ...
  # ...

  #  CRTL-F - Open selected file in Neovim
  bind -m emacs-standard '"\C-f": " \C-b\C-k \C-u`__fzf_nvim__`\e\C-e\er\C-m"'
  bind -m vi-command '"\C-f": "\C-z\C-f\C-z"'
  bind -m vi-insert '"\C-f": "\C-z\C-f\C-z"'
else
  # CTRL-T - Paste the selected file path into the command line
  # ...
  # ...

  # CTRL-R - Paste the selected command from history into the command line
  # ...
  # ...

  # ** CRTL-F - Open selected file in Neovim
  bind -m emacs-standard -x '"\C-f": __fzf_nvim__'
  bind -m vi-command -x '"\C-f": __fzf_nvim__'
  bind -m vi-insert -x '"\C-f": __fzf_nvim__'
fi
```

