# Jetpack Starship Config

Starship prompt powered by the [Jetpack preset](https://starship.rs/presets/jetpack) — minimalist, geometry/spaceship-inspired.

## Setup

```bash
# Install Starship
brew install starship

# Apply Jetpack preset
starship preset jetpack -o ~/.config/starship.toml

# Copy configs
cp .bashrc ~/.bashrc
cp .zshrc ~/.zshrc
cp .config/fish/config.fish ~/.config/fish/config.fish
cp .config/starship.toml ~/.config/starship.toml
cp .config/nushell/config.nu ~/.config/nushell/config.nu
cp .config/nushell/env.nu ~/.config/nushell/env.nu

# For bash right-prompt support
git clone --depth 1 https://github.com/akinomyoga/ble.sh.git ~/.local/share/blesh
make -C ~/.local/share/blesh
```

## Shells

| Shell | Right Prompt  | Transient       | Shell Icon |
|-------|--------------|-----------------|------------|
| fish  | native       | `enable_transience` | 🐠         |
| bash  | ble.sh RPS1  | ble.sh `prompt_ps1_transient='always'` | 🖥️ |
| zsh   | native RPROMPT | Starship init handles | ⚡ |
| nu    | `--right`      | n/a | — |

## Customizations

- Shell emoji indicators (🐠/🖥️/⚡) via `[shell]` module
- `add_newline = false` (no blank line between prompts)
- Trimmed `right_format` to only show: directory, git, python, time, status
- Transient past-prompt collapse to `◎`
