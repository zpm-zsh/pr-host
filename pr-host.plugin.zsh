#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

# A prompt format by design: prompt escapes (%n, %m, ...) are expanded by zsh.
: ${PR_HOST_FORMAT:='%n@%m'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

typeset -g pr_host=''

function _pr_host() {
  pr_host=''

  [[ -n ${SSH_CONNECTION:-}${SSH_TTY:-} ]] || return 0

  pr_host=" %{${c[yellow]}${c[bold]}%}${PR_HOST_FORMAT}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_host
_pr_host
