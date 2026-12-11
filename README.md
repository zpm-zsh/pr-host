# Plugin for ZSH who display user@host over SSH

Plugin creates a global variable `pr_host` that can be displayed in prompts. It is non-empty only when `SSH_CONNECTION` or `SSH_TTY` is set.

### Example

```sh
PROMPT='$pr_host ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_HOST_FORMAT` | `%n@%m` | Prompt format of the segment |

`PR_HOST_FORMAT` is a prompt format by design: it is not %-escaped, so prompt escapes such as `%n`, `%m`, `%M` are expanded by zsh. To show a literal `%`, write `%%`.

## Installation

### This plugin depends on [zsh-colors](https://github.com/zpm-zsh/colors)

If you don't use [zpm](https://github.com/zpm-zsh/zpm), install it manually and activate it before this plugin.
If you use zpm you don’t need to do anything

### If you use [oh-my-zsh](https://github.com/robbyrussell/oh-my-zsh)

* Clone this repository into `~/.oh-my-zsh/custom/plugins`
```sh
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/zpm-zsh/pr-host
```
* After that, add `pr-host` to your oh-my-zsh plugins array.

### If you use [Zgen](https://github.com/tarjoilija/zgen)

1. Add `zgen load zpm-zsh/pr-host` to your `.zshrc` with your other plugin
2. run `zgen save`

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-host` into your `.zshrc`
