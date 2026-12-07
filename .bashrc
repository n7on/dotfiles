PS1=" "
export LANG=en_US.UTF-8
export EDITOR=vim
export PATH="$PATH:$HOME/go/bin"
export GOPATH="$HOME/go"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"
alias ls="ls --color"

if [[ $OSTYPE == darwin* ]] && command -v brew >/dev/null; then
    BREW_PREFIX="$(brew --prefix)"
    eval "$(brew shellenv)"
    export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
    for p in coreutils findutils grep gnu-sed gawk; do
        export PATH="$BREW_PREFIX/opt/$p/libexec/gnubin:$PATH"
    done
    export MANPATH="$BREW_PREFIX/opt/coreutils/libexec/gnuman:$MANPATH"
    [[ -r "$BREW_PREFIX/etc/profile.d/bash_completion.sh" ]] && . "$BREW_PREFIX/etc/profile.d/bash_completion.sh"
    command -v python3.11 >/dev/null && alias python3="python3.11"
else
    [[ -r /usr/share/bash-completion/bash_completion ]] && . /usr/share/bash-completion/bash_completion
fi

command -v fzf >/dev/null && eval "$(fzf --bash)"

if [[ -d "$HOME/Source/jig/bin" ]]; then
    export PATH="$HOME/Source/jig/bin:$PATH"
    source <(jig completion bash)
fi
export LIBVIRT_DEFAULT_URI="qemu+ssh://anton@hyperion.lan/system"
#source ~/.local/share/bash-completion/completions/virsh
