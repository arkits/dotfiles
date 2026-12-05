# ~/.config/fish/config.fish
# conf.d/ is sourced before this file: fzf.fish, rustup (~/.cargo/bin), uv (~/.local/bin)

# --- Homebrew --------------------------------------------------------------
# Put Homebrew ahead of macOS system tools (e.g. brew python3 over /usr/bin/python3).
# Equivalent to `brew shellenv fish`, inlined to avoid a subprocess at startup.
if test -d /opt/homebrew
    set -gx HOMEBREW_PREFIX /opt/homebrew
    set -gx HOMEBREW_CELLAR /opt/homebrew/Cellar
    set -gx HOMEBREW_REPOSITORY /opt/homebrew
    fish_add_path --global --move --path /opt/homebrew/bin /opt/homebrew/sbin
    set -q MANPATH; or set -gx MANPATH ''
    set -gx INFOPATH /opt/homebrew/share/info $INFOPATH
end

# --- Tool paths -------------------------------------------------------------
# fish_add_path skips missing dirs and never adds duplicates (safe in nested shells).
# Earlier arguments win.
set -gx BUN_INSTALL $HOME/.bun
fish_add_path --global --path \
    $HOME/.local/bin \
    $HOME/go/bin \
    $HOME/.antigravity/antigravity/bin \
    $BUN_INSTALL/bin \
    $HOME/.opencode/bin \
    $HOME/.lmstudio/bin

# OrbStack: command-line tools and integration
source ~/.orbstack/shell/init2.fish 2>/dev/null; or true

set -gx EDITOR nvim
set -gx VISUAL $EDITOR

# --- Interactive only ---------------------------------------------------------
# mise activates itself via Homebrew's vendor_conf.d; fzf.fish via conf.d/fzf.fish.
if status is-interactive
    set -g fish_greeting  # no "Welcome to fish" banner

    type -q starship; and starship init fish | source
    type -q zoxide; and zoxide init fish | source  # z <dir>, zi for interactive

    # eza instead of ls
    if type -q eza
        alias ls 'eza --group-directories-first'
        alias ll 'eza -lh --git --group-directories-first'
        alias la 'eza -lah --git --group-directories-first'
        alias lt 'eza --tree --level=2 --git-ignore'
    end

    # git abbreviations (expand as you type)
    abbr -a g git
    abbr -a gs 'git status -sb'
    abbr -a ga 'git add'
    abbr -a gc 'git commit'
    abbr -a gca 'git commit --amend'
    abbr -a gd 'git diff'
    abbr -a gds 'git diff --staged'
    abbr -a gl 'git log --oneline --graph -20'
    abbr -a gp 'git push'
    abbr -a gpl 'git pull'
    abbr -a gco 'git checkout'
    abbr -a gsw 'git switch'
    abbr -a gb 'git branch'
end
