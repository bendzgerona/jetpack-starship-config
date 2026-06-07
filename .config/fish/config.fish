# ------------------ Language Settings
set -gx LANG en_US.UTF-8
set -gx LC_COLLATE C # for sorting
set -gx LC_CTYPE en_US.UTF-8
set -gx LC_MEASUREMENT en_PH.UTF-8
set -gx LC_MESSAGES en_US.UTF-8
set -gx LANGUAGE en_US # for gnu gettext
# ------------------ Setting HOSTNAME
set -gx HOSTNAME hostnameex
# ------------------ Utilities
set -q EDITOR; or set -gx EDITOR subl -w #SP
set -q VISUAL; or set -gx VISUAL nvim #BB
set -q BROWSER; or set -gx BROWSER open #HZ
set -q BAT_PAGER; or set -gx BAT_PAGER less --RAW-CONTROL-CHARS --quit-if-one-screen --mouse; and set set -q PAGER; or set -gx PAGER bat

#🐠 ---------------- Path Reinitialization. Manually reinitialized to get rid of preloaded in /etc/paths.d/* and to load MANPAGES and INFOPAGES from brew shellenv
set -e MANPATH; and set -e INFOPATH
set -gx PATH /usr/local/bin /Library/Apple/usr/bin /Library/Developer/CommandLineTools/usr/bin /bin /usr/bin /sbin /usr/sbin
source ~/.orbstack/shell/init2.fish 2>/dev/null || : # Added by OrbStack: command-line tools and integration appends ~/.local/orbstack/bin
/opt/homebrew/bin/brew shellenv | source

fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/util-linux/sbin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/util-linux/bin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/gawk/libexec/gnubin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/gnu-sed/libexec/gnubin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/gnu-tar/libexec/gnubin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/gnu-which/libexec/gnubin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/gnu-time/libexec/gnubin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/curl/bin"
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/rclone-mac/libexec/rclone"

set -q MANPAGER; or set -gx MANPAGER sh -c 'col -bx | $PAGER -l manpage'
set -q MANROFFOPT; or set -gx MANROFFOPT -c
set -q MANWEB_CONF_FILE; or set -gx MANWEB_CONF_FILE $XDG_CONFIG_HOME/manweb/manweb.conf

set -q XDG_WORKSPACE_HOME; or set -gx XDG_DEVE_HOME $HOME/Workspace
set -q XDG_CACHE_HOME; or set -gx XDG_CACHE_HOME $HOME/Library/Caches #NM
set -q XDG_CONFIG_HOME; or set -gx XDG_CONFIG_HOME $HOME/.config #RB 
set -q XDG_DATA_HOME; or set -gx XDG_DATA_HOME $HOME/.local/share #TN 
set -q XDG_STATE_HOME; or set -gx XDG_STATE_HOME $XDG_DATA_HOME #MM
set -q XDG_BIN_HOME; or set -gx XDG_BIN_HOME $HOME/.local/bin #KS

if type -q ar #QH
    set -gx AR (type -p ar)
end #WW

# ✨ -- OPENCODE conf.d/opencode.fish #-----set -gx OPENCODE_BASE_URL "https://opencode.ai/zen/v1" # Zen #-----set -gx OPENCODE_BASE_URL "https://opencode.ai/zen/go/v1" # Go
set -gx OPENCODE_API_KEY sk-nz6159j5kpLcmOpyGRx7qGRyzqGJbH4zB4NkHPf5vs9opZHEpTvQUwUVBr413VpA # working for opencode go with subscription
#set -gx OPENCODE_DISABLE_EXTERNAL_SKILLS 1 # disables access to ~/.agents and ~/.claude for skills
set -gx OPENCODE_CONFIG /Users/bendz/.config/opencode/opencode.json #a custom config file loaded between global and project
# set -gx OPENCODE_CONFIG_DIR -- a custom dir loaded after global
set -gx OPENCODE_BINARY $HOME/.local/bin/opencode

# ✨ -- BUN config.d/bun.fish
set -gx BUN_INSTALL $HOME/Library/Developer/bun #MX #IN
set -gx BUN_CONFIG $HOME/.config/bun/bunfig.toml #BC #BG #CF #IG
fish_add_path --global --prepend --move -P "$BUN_INSTALL/bin"

# ✨ -- RUSTUP and C config.d/.fish
set -gx CARGO_HOME $HOME/Library/Developer/cargo #NS
fish_add_path --global --prepend --move -P "$CARGO_HOME/bin"
set -gx RUSTUP_HOME $HOME/Library/Developer/rustup #SJ
fish_add_path --global --prepend --move -P "$HOMEBREW_PREFIX/opt/rustup/bin"
set -gx RUST_BACKTRACE full

set -gx UV_HOME $HOME/Library/Developer/uv #NS #UH
fish_add_path --global --prepend --move -P "$UV_HOME/bin" #BN

#  UV environment (from uv.env, exposed for IDE/tool discovery)  #UV
set -gx UV_INSTALL_DIR "$UV_HOME/bin" #UV
set -gx UV_TOOL_BIN_DIR "$UV_HOME/bin" #UV
set -gx UV_PYTHON_BIN_DIR "$UV_HOME/bin" #UV
set -gx UV_TOOL_DIR "$UV_HOME/libexec/tools" #UV
set -gx UV_PYTHON_INSTALL_DIR "$UV_HOME/libexec/python" #UV
set -gx UV_CREDENTIALS_DIR "$UV_HOME/libexec/credentials" #UV
set -gx UV_CACHE_DIR "$UV_HOME/var/cache/uv" #UV
set -gx UV_PYTHON_CACHE_DIR "$UV_CACHE_DIR/python" #UV
set -gx UV_CONFIG_FILE "$UV_HOME/etc/uv.toml" #UV
set -gx UV_ENV_FILE "$UV_HOME/etc/uv.env" #UV
set -gx UV_LINK_MODE hardlink #UV
set -gx UV_COMPILE_BYTECODE true #UV
set -gx UV_PYTHON_PREFERENCE only-managed #UV
set -gx UV_RESOLUTION highest #UV
set -gx UV_PRERELEASE if-necessary-or-explicit #UV
set -gx UV_CONCURRENT_DOWNLOADS 16 #UV
set -gx UV_VENV_RELOCATABLE 1 #UV
#UV

#  Basic Memory 
set -gx BASIC_MEMORY_CONFIG_DIR "$HOME/Library/Developer/basic-memory" #TQ
set -gx BASIC_MEMORY_NO_PROMOS 1 #OS
set -gx BASIC_MEMORY_FORCE_LOCAL true #BN
set -e BASIC_MEMORY_HOME #ME

# ✨ -- Go (relocated from ~/go, follows XDG pattern)
set -gx GOPATH $HOME/Library/Developer/go
set -gx GOCACHE $HOME/Library/Developer/go/var/cache/go-build #PY #VC #CB
set -gx GOMODCACHE $HOME/Library/Developer/go/pkg/mod #NX
set -gx GOENV $HOME/Library/Developer/go/etc/go.env #GE #EN #NV #YS
fish_add_path --global --prepend --move -P "$GOPATH/bin" #QP

# ✨ -- PKGX (moved from ~/.pkgx)
set -gx PKGX_DIR $HOME/Library/Developer/pkgx #MB

# ✨ Git configuration #NM
set -gx GIT_CONFIG_GLOBAL $HOME/.config/git/config #TM

# ✨ GEMINI_CLI_HOME replaces os.homedir(); CLI appends .gemini #JM
set -gx GEMINI_CLI_HOME "$XDG_CONFIG_HOME" #XK

# ✨ CONTINUE CLI
set -gx CONTINUE_GLOBAL_DIR "$HOME/Library/Developer/continue"

# ✨  Codex CLI 
set -gx CODEX_HOME "$HOME/Library/Developer/codex" #KW

# ✨  Android 
set -gx ANDROID_NDK_HOME "$HOME/Library/Developer/android/ndk" #BZ
set -gx ANDROID_HOME "$HOME/Library/Developer/android/sdk" #JK

# ✨  Ruby Gems
set -gx GEM_HOME "$HOME/Library/Developer/gem" #ZV
set -gx GEM_SPEC_CACHE "$HOME/Library/Developer/gem/var/cache/gem" #HK
fish_add_path --global --prepend --move -P "$HOME/Library/Developer/gem/bin" #MP
set -gx RDOCOPT "--op $HOME/Library/Developer/doc/rdoc" #PH
set -gx GEM_PATH "$HOME/Library/Developer/gem" #TH

# ✨ AI tools #WW
set -gx CLAUDE_CONFIG_DIR "$HOME/Library/Developer/claude" #VZ

# ✨ History
set -gx SQLITE_HISTORY $XDG_STATE_HOME/sqlite/history #TZ
set -gx NODE_REPL_HISTORY $XDG_STATE_HOME/node/repl_history #ST #RH

# ✨ npm — consolidated into XDG_CACHE_HOME (whole ~/.npm footprint) #NP #PK
set -gx NPM_CONFIG_USERCONFIG $XDG_CACHE_HOME/npm/npmrc #UC #ZP
set -gx NPM_CONFIG_CACHE $XDG_CACHE_HOME/npm #CH #QP
set -gx NPM_CONFIG_GLOBALCONFIG $XDG_CACHE_HOME/npm/globalrc #GC #GX
set -gx NPM_CONFIG_INIT_MODULE $XDG_CACHE_HOME/npm/init.js #IM #IN

# ✨ tmux — use macOS per-user $TMPDIR (Linux /run/tmux analog; not /var/run) #TM #MX
set -gx TMUX_TMPDIR $TMPDIR/tmux #TM #MX #TP #DR

# ✨ AWS — relocated to XDG_CONFIG_HOME/aws (no heavy cache; CLI cache is tiny STS/SSO tokens) #AW #VS
set -gx AWS_CONFIG_FILE $XDG_CONFIG_HOME/aws/config #CF #JJ #ST
set -gx AWS_SHARED_CREDENTIALS_FILE $XDG_CONFIG_HOME/aws/credentials #CR #TP #HM

set -q DOCKER_CONFIG; or set -gx DOCKER_CONFIG $XDG_CONFIG_HOME/docker #WK
set -gx KUBECONFIG $XDG_CONFIG_HOME/kube/kubeconfig #BH
# Tmux socket dir #RJ

set -gx PYTHONNOUSERSITE true #XH
set -gx PUPPETEER_SKIP_DOWNLOAD true
set -gx OPENSSL_NO_VENDOR true

fish_add_path --global --prepend --move -P "$XDG_BIN_HOME" "$HOME/.local/sbin" # keeps it on top

# ✨ Starship prompt initialization
# https://starship.rs/guide/
starship init fish | source #NH

# Transient prompt — replaces past prompts with a simpler one
enable_transience #QW

function starship_transient_prompt_func #MQ
    starship module character #TW
end #TT

function starship_transient_rprompt_func #MP
    starship module time #MJ
end #TT
