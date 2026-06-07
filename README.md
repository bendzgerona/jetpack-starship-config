#  Jetpack Starship Config

> Cross-shell prompt powered by the [Jetpack preset](https://starship.rs/presets/jetpack) — minimalist, geometry/spaceship-inspired.

[![Starship](https://img.shields.io/badge/starship-1.25.1-blue)](https://starship.rs)
[![Shells](https://img.shields.io/badge/shells-fish%20%7C%20bash%20%7C%20zsh%20%7C%20nu-brightgreen)](#shells)
[![License](https://img.shields.io/badge/license-MIT-green)](LICENSE)

---

##  Preview

```
 🐠 ◎                         ⌂ ~/projects/app  10:30
```
```
 ✘ 1  🖥️  ○                    ⌂ /tmp             10:30
```

Line 1: shell emoji + character (left) · directory + time (right)
Line 2: (input area, no extra blank line)

##  Features

- **Two-line layout** — info and input separated, no wasted space
- **Right-aligned context** — directory, git branch, python venv, time, battery
- **Shell-aware icons** — 🐠 fish · 🖥️ bash · ⚡ zsh
- **Transient collapse** — past prompts collapse to `◎` after each command
- **Error indication** — `○` purple on failure, `◎` yellow on success
- **Zero bloat** — `add_newline = false`, trimmed right_format

##  Quick Start

```bash
# 1. Install Starship
brew install starship

# 2. Clone this repo
git clone https://github.com/bendzgerona/jetpack-starship-config.git
cd jetpack-starship-config

# 3. Apply configs
cp starship.toml ~/.config/starship.toml
cp .bashrc ~/.bashrc && cp .zshrc ~/.zshrc
cp -r .config/fish ~/.config/fish
cp -r .config/nushell ~/.config/nushell

# 4. For bash right-prompt (optional)
git clone --depth 1 https://github.com/akinomyoga/ble.sh.git ~/.local/share/blesh
make -C ~/.local/share/blesh

# 5. Reload your shell
exec fish    # or exec zsh / exec bash / exec nu
```

##  Shells

### fish

| Feature         | Implementation                              |
|----------------|---------------------------------------------|
| Right prompt    | native `fish_right_prompt`                    |
| Transient       | `enable_transience` + custom functions        |
| Init            | `starship init fish \| source` in `config.fish` |

### bash

| Feature         | Implementation                              |
|----------------|---------------------------------------------|
| Right prompt    | [ble.sh](https://github.com/akinomyoga/ble.sh) RPS1 |
| Transient       | `bleopt prompt_ps1_transient='always'`        |
| Init            | `eval "$(starship init bash)"` in `.bashrc`     |

### zsh

| Feature         | Implementation                              |
|----------------|---------------------------------------------|
| Right prompt    | native `RPROMPT`                              |
| Transient       | Starship init script handles automatically  |
| Init            | `eval "$(starship init zsh)"` in `.zshrc`      |

### nushell

| Feature         | Implementation                              |
|----------------|---------------------------------------------|
| Right prompt    | `starship prompt --right` CLI flag            |
| Transient       | not supported                               |
| Init            | `use ~/.cache/starship/init.nu` in `env.nu`   |

##  Configuration

All customization lives in `starship.toml` (274 lines). Key overrides from the stock Jetpack preset:

| Setting          | Stock Jetpack           | This config                     |
|-----------------|-------------------------|---------------------------------|
| Shell indicators | `bsh` / `fsh` / `zsh`    | 🖥️ / 🐠 / ⚡ (emoji)            |
| `add_newline`     | `true`                    | `false`                           |
| `right_format`    | 78 modules               | 8 modules (directory, git, python, time, status, battery, os) |
| Transient         | disabled                 | enabled (fish + bash)           |

### Adjusting modules

```toml
# starship.toml

# Change the character symbol
[character]
success_symbol = "[❯](bold green)"

# Show full path
[directory]
truncation_length = 0

# Always show username
[username]
show_always = true
```

##  Dependencies

| Tool    | Version | Purpose                      |
|---------|---------|------------------------------|
| Starship| ≥ 1.20  | Prompt engine                |
| ble.sh  | ≥ 0.4   | Bash right-prompt + transient|
| Nerd Font | any   | Icon rendering               |

##  License

MIT
