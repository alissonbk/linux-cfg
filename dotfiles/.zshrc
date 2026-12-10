# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/alisson/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# keys to home, end and del
bindkey  "^[[3~"  delete-char
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey '\e[H' beginning-of-line   # Home
bindkey '\e[F' end-of-line         # End
bindkey '\e[1~' beginning-of-line
bindkey '\e[4~' end-of-line



typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

#neofetch

#Darkmode
export GTK_THEME=Arc-Dark
# Set QT to use dark mode
export QT_QPA_PLATFORMTHEME=qt5ct
export GTK2_RC_FILES=/usr/share/themes/Adwaita-dark/gtk-2.0/gtkrc
export QT_STYLE_OVERRIDE=Adwaita-Dark

# Home, End, Del, Ctrl left, Ctrl righ
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
[[ ! -r '/home/alisson/.opam/opam-init/init.zsh' ]] || source '/home/alisson/.opam/opam-init/init.zsh' > /dev/null 2> /dev/null
# END opam configuration
source /usr/share/nvm/init-nvm.sh


#fzf
source <(fzf --zsh)

#rust binaries
#export PATH=$PATH:/home/alisson/.cargo/bin

# default jvm from archlinux-java
export JAVA_HOME=/usr/lib/jvm/default 

#Aliases
alias tsinit="sh ~/Apps/tsinit.sh"
alias g="googler"
alias crun="sh ~/Apps/cRunner.sh"
alias bfmt="numfmt --to=iec-i --suffix=B --format=\"%9.2f\""
alias dblog="sh ~/Apps/pgLogs.sh"
alias postman-agent="exec ~/Apps/postman-agent/agent"
alias get_idf='. $HOME/esp/esp-idf/export.sh'
alias kill_monitor='sh ~/Apps/kill-idf-monitor.sh'
alias prod-nix-old='ssh zeit@193.123.113.29'
alias prod-alissonbk='ssh -i ~/.ssh/oracle-key opc@167.126.17.49'
alias prod-nix='ssh zeit@167.126.27.173'
alias staging-nix='ssh zeit@144.33.12.213'
alias internal-nix='ssh zeit@167.126.44.8'
alias test-freeipa='ssh -i ~/.ssh/oracle-key-zeit opc@167.126.27.251'
alias mac-zeit='ssh alisson@100.64.0.9'

export EDITOR="code --wait"
export ANDROID_NDK_HOME="~/Android/Sdk/ndk/27.1.12297006"

alias ls='ls --color=auto'


source $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh


HISTSIZE=1000
HISTFILESIZE=2000

# opencode
export PATH=/home/alisson/.opencode/bin:/home/alisson/go/bin:$PATH

#export GOPATH=/home/alisson/go/bin
export XDG_RUNTIME_DIR=/run/user/$(id -u)
export XDG_RUNTIME_DIR=/run/user/$(id -u)

#Android
#export ANDROID_HOME=$HOME/Android/Sdk
#AAPT2
export PATH=$PATH:/home/alisson/Android/Sdk/build-tools/37.0.0


# Enable indication of IN_NIX_SHELL so p10k can detect it
function nix() {
  if [[ "$1" == "shell" ]]; then
    command nix "$@" --command zsh -c '
      export IN_NIX_SHELL=impure
      exec zsh
    '
  else
    command nix "$@"
  fi
}
