#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors

unset SSH_CONNECTION SSH_TTY
load_plugin pr-host

run_hooks
assert_eq '' "$pr_host" 'hidden outside SSH'

SSH_CONNECTION='1.2.3.4 5 6.7.8.9 22'
run_hooks
assert_match '^ ' "$pr_host" 'segment starts with one space'
assert_match '%n@%m' "$pr_host" 'default format is the prompt escapes'

PR_HOST_FORMAT='%m'
run_hooks
assert_match '%m' "$pr_host" 'PR_HOST_FORMAT set after load takes effect'
assert_eq 0 "$(print -r -- "$pr_host" | grep -c '%n')" 'custom format replaces default'

unset SSH_CONNECTION
SSH_TTY=/dev/pts/1
run_hooks
assert_match '%m' "$pr_host" 'SSH_TTY alone shows the segment'

unset SSH_TTY
run_hooks
assert_eq '' "$pr_host" 'hidden again after SSH vars are gone'

harness_finish
