# `jetpack-starship-config`

Starship prompt configuration — works in fish, bash, zsh, and nushell out of the box.

[![Starship](https://img.shields.io/badge/starship-1.25.1-blue)](https://starship.rs)
[![Shells](https://img.shields.io/badge/shells-fish%20%7C%20bash%20%7C%20zsh%20%7C%20nu-brightgreen)](#shells)

> [!NOTE]
> Bash right-prompt requires [ble.sh](https://github.com/akinomyoga/ble.sh). Everything else works with just Starship.

## Quickstart

```sh
$ brew install starship
$ git clone https://github.com/bendzgerona/jetpack-starship-config.git
$ cd jetpack-starship-config
$ cp .config/starship.toml ~/.config/starship.toml
$ cp .bashrc ~/.bashrc && cp .zshrc ~/.zshrc
$ cp -r .config/fish ~/.config/fish
$ cp .config/nushell/* ~/.config/nushell/

# bash right-prompt (optional)
$ git clone --depth 1 https://github.com/akinomyoga/ble.sh.git ~/.local/share/blesh
$ make -C ~/.local/share/blesh

$ exec fish
```

That's it. Your prompt becomes:

```
 🐠 ◎                         ⌂ ~/projects/app  10:30
```

Line 1 has your shell and working context. Line 2 is where you type.

## What You Get

Shell-aware icons. Fish gets 🐠, bash gets 🖥️, zsh gets ⚡.

Right-aligned context. Directory, git branch, python venv, and the time live on the right edge of line 1.

Transient collapse. Past prompts shrink to just `◎` after each command. Fish and bash. Zsh's handled by Starship's init. Nushell doesn't support it.

Error awareness. Commands that fail turn the character `◎` → `○` and show the exit code.

No blank lines between prompts. `add_newline = false`. Dense, not cramped.

## Shells

### fish

Everything works. Right prompt via native `fish_right_prompt`. Transient via `enable_transience`.

```fish
# ~/.config/fish/config.fish
starship init fish | source
enable_transience
```

### bash

Right prompt and transient need [ble.sh](https://github.com/akinomyoga/ble.sh). Without it you still get the left prompt with shell icon and error handling.

```bash
# ~/.bashrc
[ -f ~/.local/share/blesh/out/ble.sh ] && source ~/.local/share/blesh/out/ble.sh
eval "$(starship init bash)"
```

### zsh

Right prompt via native `RPROMPT`. Transient handled by Starship's init. No extra config.

```zsh
# ~/.zshrc
eval "$(starship init zsh)"
```

### nushell

Right prompt via `starship prompt --right`. No transient prompt support.

```nu
# config.nu
$env.PROMPT_COMMAND = {|| starship prompt --status=$env.LAST_EXIT_CODE }
$env.PROMPT_COMMAND_RIGHT = {|| starship prompt --right --status=$env.LAST_EXIT_CODE }
```

## Customizing

Edit `~/.config/starship.toml`. It's 274 lines, most of which are Jetpack's language-icon symbols. The parts you'll want to touch:

```toml
# Change the character
[character]
success_symbol = "[❯](bold green)"

# Show full paths
[directory]
truncation_length = 0

# Swap shell indicators
[shell]
fish_indicator = '  '
bash_indicator = '  '
```

For everything else: `starship explain` breaks down what each module does, or see [starship.rs/config](https://starship.rs/config/).

## What's Different from Stock Jetpack

- Shell indicators use emoji instead of `bsh`/`fsh`/`zsh`
- `right_format` trimmed from 78 modules down to 8 (directory, git, python, time, status, battery, os)
- `add_newline = false` — no blank line between consecutive prompts
- Transient collapse enabled in fish and bash

## Caveats

Bash right-prompt requires ble.sh. Not optional.

Nushell's `continuation_prompt` isn't supported by Starship. Lines that wrap won't get the `▸▹` prefix. Minor visual issue on very long prompts.

You'll need a [Nerd Font](https://www.nerdfonts.com) for the powerline separators and shell emoji to render correctly.

## License

MIT
