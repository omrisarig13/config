#!/bin/bash
#
# ~/.bashrc
#
alias mvim="vim"
alias vimm="vim"
export VISUAL='nvim'
export EDITOR="$VISUAL"

export NIX_PATH="nixpkgs=https://nixos.org/channels/nixpkgs-unstable/nixexprs.tar.xz"
# export NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/refs/heads/release-25.11.tar.gz"
export PATH="$HOME/.nix-profile/bin:$PATH"

alias ls="ls --color"
alias ll="ls -la --color"
alias l="ls -b --color"
alias ..="cd ../"
alias ...="cd ../../"
alias ....="cd ../../../"
alias .....="cd ../../../../"
alias ......="cd ../../../../../"
alias .......="cd ../../../../../../"
alias ........="cd ../../../../../../../"
alias .........="cd ../../../../../../../../"
alias ..........="cd ../../../../../../../../../"
alias ...........="cd ../../../../../../../../../../"
alias ............="cd ../../../../../../../../../../../"
alias .............="cd ../../../../../../../../../../../../"
alias ..............="cd ../../../../../../../../../../../../../"
alias ...............="cd ../../../../../../../../../../../../../../"
alias ................="cd ../../../../../../../../../../../../../../../"
alias .................="cd ../../../../../../../../../../../../../../../../"
alias ..................="cd ../../../../../../../../../../../../../../../../../"
alias ...................="cd ../../../../../../../../../../../../../../../../../../"
alias remove_exes="find . -perm -1 -type f -maxdepth 1 2>/dev/null | xargs rm"
alias ivm="mvim"

alias :e="mvim"
alias :q="exit"
alias :qa="exit"
alias :w=
alias :wa=

alias python=python3

# Some custom commands
alias cmak="cmake"
alias camke="cmake"
alias amke="make"

# alias wgit="git.exe"

# export LD_LIBRARY_PATH="${PATH}:/usr/local/lib"

[[ $- != *i* ]] && return

[[ -f "$HOME/.extend.bashrc" ]] && . "$HOME/.extend.bashrc"

[ -r /usr/share/bash-completion/bash_completion   ] && . /usr/share/bash-completion/bash_completion

# Function to source a file with optional warning
source_if_exists() {
    local file="$1"
    local description="$2"

    if [[ -f "$file" ]]; then
        . "$file"
    else
        echo "Warning: No $description configured"
    fi
}

# Add git data
source_if_exists "$HOME/.config/personal/git-prompt.sh" "git prompt"
source_if_exists "$HOME/.config/personal/bin/bashmarks.sh" "bashmarks"
export PATH="${PATH}:$HOME/.config/git/git-extra-commands/bin"

# For now, done by oh-my-posh
# Timer for command execution
# timer_start() {
#     timer=${timer:-$(date +%s)}
# }
#
# timer_stop() {
#     local end_time
#     local elapsed
#     end_time=$(date +%s)
#     elapsed=$((end_time - timer))
#     timer_show=$(printf "%d" $elapsed)
#     unset timer
# }
#
# trap 'timer_start' DEBUG
#
# export GIT_PS1_SHOWCONFLICTSTATE="yes"
# export GIT_PS1_DESCRIBE_STYLE="branch"
# PROMPT_COMMAND='timer_stop'
# PS1='\[\033[1;31m\][${timer_show}] \[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[35m\]\w\[\033[m\]\[\033[36m\]$(__git_ps1 " (%s)")\[\033[00m\] \n$ '

bind "set completion-ignore-case on"
bind "set show-all-if-ambiguous on"
set -o vi
bind -m vi-insert "\C-l":clear-screen
bind '"hh":vi-movement-mode'

export LIBGPHOTO2_INSTALL_PATH=$HOME/.local

shopt -s cdspell

fortune | cowsay -f tux

alias groot='cd "$(git rev-parse --show-toplevel)"'
alias groot2='groot ; cd .. ; groot'
alias groot3='groot ; cd .. ; groot ; cd .. ; groot'

export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/kitty.app/bin:$PATH"

# MANPATH is being later on overridden by CHEN scripts - so instead of fighting
# with this script, simply override the `man` command to prefix it with my own
# manpath
man() {
    MANPATH="$MY_MANPATH:$MANPATH" command man "$@"
}

colors() {
	local fgc bgc vals seq0

	printf "Color escapes are %s\n" "\e[\${value};...;\${value}m"
	printf "Values 30..37 are \e[33mforeground colors\e[m\n"
	printf "Values 40..47 are \e[43mbackground colors\e[m\n"
	printf "Value  1 gives a  \e[1mbold-faced look\e[m\n\n"

	# foreground colors
	for fgc in {30..37}; do
		# background colors
		for bgc in {40..47}; do
			fgc=${fgc#37} # white
			bgc=${bgc#40} # black

			vals="${fgc:+$fgc;}${bgc}"
			vals=${vals%%;}

			seq0="${vals:+\e[${vals}m}"
			printf "  %-9s" "${seq0:-(default)}"
			printf " ${seq0}TEXT\e[m"
			printf " \e[${vals:+${vals+$vals;}}1mBOLD\e[m"
		done
		echo; echo
	done
}

eval $(ssh-agent -s) >/dev/null
ssh-add $HOME/.ssh/id_ed25519 >/dev/null 2>/dev/null

_posh_use_config() {
    local init
    init=$(oh-my-posh init bash --config "$1") || return
    eval "$init"
    set_poshcontext() {
        _posh_git_context
    }
}

prompt_regular() {
    _posh_use_config "$HOME/.config/personal/oh-my-posh.json"
}

prompt_large() {
    _posh_use_config "$HOME/.config/personal/oh-my-posh-large.json"
}

_posh_git_context() {
    export POSH_GIT_AHEAD= POSH_GIT_BEHIND=
    [[ "$POSH_CONFIG" == "$HOME/.config/personal/oh-my-posh-large.json" ]] || return 0

    local counts
    counts=$(git rev-list --left-right --count 'HEAD...@{upstream}' 2>/dev/null) || return 0
    read -r POSH_GIT_AHEAD POSH_GIT_BEHIND <<< "$counts"
}

prompt_regular

# vim: ft=bash
