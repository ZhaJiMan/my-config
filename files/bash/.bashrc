for f in ~/.bashrc.d/*.sh; do
    [[ -f $f ]] && source "$f"
done

# alias
alias ll='ls -lha'
alias src='source ~/.bashrc'
alias ssha='eval "$(ssh-agent -s)"'

# windows
alias exp='/mnt/c/Windows/explorer.exe'
alias vw='vim /mnt/c/Users/zhajiman/.wezterm.lua'
alias vp='vim /mnt/c/Users/zhajiman/Documents/PowerShell/profile.ps1'

# python
alias ipy='ipython'
alias pyt='python -m unittest'
alias de='deactivate'
alias venv='source .venv/bin/activate'
alias base='use_venv ~/uv-base/.venv'

# go
alias gf='go fmt'
alias gr='go run'

# vim
export EDITOR=vim
alias vc='vim ~/.vim/vimrc'
alias vb='vim ~/.bashrc'
alias vp='vim ~/.profile'
alias vt='vim ~/.tmux.conf'
alias vm='vim ~/.config/mise/config.toml'

# mise
if command -v mise &> /dev/null; then
    eval "$(mise activate bash)"
fi

# uv
if command -v uv &> /dev/null; then
    eval "$(uv generate-shell-completion bash)"
    eval "$(uvx --generate-shell-completion bash)"
fi

# ruff
alias rf='ruff format'
alias rc='ruff check'
rfc() { ruff format "$@" && ruff check "$@"; }
rfcc() { ruff format "$@" && ruff check --fix "$@"; }

# line_profiler
export LINE_PROFILE=1

# yazi
function y() {
    local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
    command yazi "$@" --cwd-file="$tmp"
    IFS= read -r -d '' cwd < "$tmp"
    [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
    rm -f -- "$tmp"
}

# fzf
if command -v fzf &> /dev/null; then
    eval "$(fzf --bash)"
fi

# kubectl
alias k=kubectl
if command -v kubectl &> /dev/null; then
    source <(kubectl completion bash)
    complete -o default -F __start_kubectl k
fi

# pi
alias pin='pi --no-session'
alias pic='pi -c'
alias pir='pi -r'
export PI_SKIP_VERSION_CHECK=1

# secrets
[ -f ~/.secrets ] && source ~/.secrets
