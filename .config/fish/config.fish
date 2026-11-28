# PATH: outside is-interactive so `fish -c` and scripts see it too (fish_add_path skips duplicates)
set -gx PNPM_HOME "$HOME/.pnpm"
fish_add_path --global $HOME/(string match -rv '^\s*(#|$)' < $HOME/.config/shell/paths)

if status is-interactive
    # Commands to run in interactive sessions can go here

    fish_config theme choose nord # themes/nord.theme

    string match -q "$TERM_PROGRAM" vscode
    and . (code --locate-shell-integration-path fish)

    set -g fish_greeting ""


    # fzf default options
    set -gx fzf_preview_dir_cmd "eza -l --color=always --group-directories-first --icons"
    set -gx FZF_DEFAULT_COMMAND 'fd --type file --color=always'
    set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
    set -gx FZF_DEFAULT_OPTS "
    --ansi
    --cycle --layout=reverse --border --height=90% --preview-window=wrap --marker='*'
    "

    set -gx MANPAGER "sh -c 'sed -u -e \"s/\\x1B\[[0-9;]*m//g; s/.\\x08//g\" | bat -p -lman'"

    # bat default options
    set -gx BAT_THEME ansi

    # set LS_COLORS using vivid
    set -gx LS_COLORS (vivid generate nord)

    # Aliases
    alias ..="cd .."
    alias ...="cd ../.."
    alias ....="cd ../../.."
    alias java='java.exe'
    alias javac='javac.exe'

    # Abbreviation
    source $HOME/.config/fish/abbr.fish

    # Utilities
    functions --query __zoxide_cd_internal
    or functions --copy cd __zoxide_cd_internal
    zoxide init --cmd cd fish | source

    # fzf.fish
    fzf_configure_bindings --directory=\cf --variables=\e\cv
    set fzf_diff_highlighter delta
end
