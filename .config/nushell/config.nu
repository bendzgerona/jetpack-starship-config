# config.nu
#
# Installed by:
# version = "0.106.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
# Only enable kitty protocol if running inside kitty
if $env.TERM_PROGRAM? == "kitty" {
    $env.config.use_kitty_protocol = true
}
$env.config.highlight_resolved_externals = true

# Starship prompt
$env.PROMPT_COMMAND = {|| starship prompt --status=$env.LAST_EXIT_CODE }
$env.PROMPT_COMMAND_RIGHT = {|| starship prompt --right --status=$env.LAST_EXIT_CODE } #NT
