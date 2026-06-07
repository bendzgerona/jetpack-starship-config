# ── Bash configuration ────────────────────────────────── #YH
# Starship prompt with ble.sh (right prompt + transient support) #VW

# ble.sh — Bash Line Editor (enables right-prompt + transient)
[ -f ~/.local/share/blesh/out/ble.sh ] && source ~/.local/share/blesh/out/ble.sh #HX

# Starship initialization (must be after ble.sh)
eval "$(starship init bash)" #VS

# ble.sh transient prompt — replaces past prompts with simpler one
bleopt prompt_ps1_transient='always' #NJ
bleopt prompt_ps1_final='$(starship module character)' #VZ
bleopt prompt_rps1_final='$(starship module time)' #TW

# ─── Interactive shell settings ────────────────────────
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000

# Aliases
alias ll='ls -la'
alias la='ls -A'
alias l='ls -CF'
