PS1=" "
export LANG=en_US.UTF-8
export EDITOR=vim
export PATH="/opt/homebrew/bin:$PATH"
eval "$(brew shellenv)"
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
export PATH="$PATH:$HOME/go/bin"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"

alias python3="python3.11"
eval "$(fzf --bash)"
[[ -r "$(brew --prefix)/etc/profile.d/bash_completion.sh" ]] && . "$(brew --prefix)/etc/profile.d/bash_completion.sh"

export PATH="$(brew --prefix)/opt/coreutils/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/findutils/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/grep/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/gnu-sed/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/gawk/libexec/gnubin:$PATH"

export PATH="$HOME/Source/jig/bin:$PATH"
source <(jig completion bash)
export LIBVIRT_DEFAULT_URI="qemu+ssh://anton@hyperion.lan/system"

source ~/.local/share/bash-completion/completions/virsh
