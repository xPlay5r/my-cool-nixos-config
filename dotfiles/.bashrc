#! /usr/bin/env bash

# .bashrc

# https://www.gnu.org/software/bash/manual/bash.html
# Or $ info bash

# Показать это чтобы остальной .bashrc показался мнгновенным
fortune | lolcat
echo

todo_lines="$(todo list | wc -l)"
if ((todo_lines != 0)); then
  echo -e "\e[37mУ тебя \e[33m${todo_lines}\e[37m напоминаний -- см. \e[1;95m$ \e[32mtodo \e[mlist\n"
fi

# https://github.com/akinomyoga/ble.sh/wiki/Manual-%C2%A71-Introduction
# (ble.sh) Write the following line near the top of .bashrc
source -- "$(blesh-share)"/ble.sh --attach=none

# set a normal font in tty
if [[ "$TERM" == "linux" ]]; then
  setfont cyr-sun16
fi

export PATH="$PATH:/home/vlad/.local/share/nvim/mason/staging/nil/bin"
export EDITOR=nvim
export BROWSER='w3m'
export MANPAGER='nvim +Man!'
HISTTIMEFORMAT='%F %T '

alias h=history
alias ls='lsd --color auto --hyperlink auto -A'
alias l='lsd --color auto --hyperlink auto -A -l'
alias lt='lsd --color auto --hyperlink auto -A --tree'
alias li='lsd --color auto --hyperlink auto -A -i'
alias e='nvim'
alias c='nvim     +"exe \"norm  \\<C-o>\""'
alias cc='nvim    +"exe \"norm 1\\<C-o>\""'
alias ccc='nvim   +"exe \"norm 2\\<C-o>\""'
alias cccc='nvim  +"exe \"norm 3\\<C-o>\""'
alias ccccc='nvim +"exe \"norm 4\\<C-o>\""'
alias reb='sudo nixos-rebuild switch'
alias ZQ=logout
alias q=logout

function mkcd {
  mkdir "$1" && cd "$1"
}

function mkcdp {
  mkdir -p "$1" && cd "$1"
}

# this will agree with whatever you tell it
function this {
  echo "indeed it ${@}"
}

function - {
  cd -
}

# Command that is directory is executed as `cd <dir>`
shopt -s autocd

# Match hidden files with *
shopt -s dotglob

# Yes to multi-line commands (still splits single commands)
shopt -s cmdhist lithist
shopt -s histappend

# https://github.com/starship/starship/blob/main/docs/ru-RU/guide/README.md
eval "$(starship init bash)"

# (ble.sh) Write the following line at the bottom of .bashrc
[[ ! ${BLE_VERSION-} ]] || ble-attach

# vim:ts=4:
