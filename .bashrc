# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend checkwinsize

# Bash completion
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi

# Color aliases
if [ -x /usr/bin/dircolors ]; then
    eval "$(dircolors -b ~/.dircolors 2>/dev/null || dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# WSL: add Windows host to /etc/hosts
export winhost=$(awk '/nameserver/ { print $2; exit }' /etc/resolv.conf)
if [ -n "$winhost" ] && ! grep -qP "\bwinhost\b" /etc/hosts; then
    printf "%s\twinhost\n" "$winhost" | sudo tee -a /etc/hosts > /dev/null
fi

# fnm (Node versions)
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
    export PATH="$FNM_PATH:$PATH"
    eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell bash)"
fi

# Toolchain PATH, shared with fish (~/.config/shell/paths)
pre=""  # build in file order, then prepend once, so the first line wins (same as fish_add_path)
while read -r d; do
    case "$d" in ''|'#'*) continue ;; esac
    case ":$PATH:" in *":$HOME/$d:"*) ;; *) pre="$pre$HOME/$d:" ;; esac
done < "$HOME/.config/shell/paths"
export PATH="$pre$PATH" PNPM_HOME="$HOME/.pnpm"
unset pre d
