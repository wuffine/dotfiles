alias cp="cp -iv"
alias mv="mv -iv"
alias rm="rm -vI"
alias df="df -Th"
alias mkdir="mkdir -pv"
alias yt="yt-dlp --embed-metadata -i"
alias yta="yt -x -f bestaudio/best"
alias ffmpeg="ffmpeg -hide_banner"
	
alias ls="ls -AF --color"
alias la='ls -lh'
alias lss="ls | fnf"
alias grep="grep --color=auto"
alias diff="diff --color=auto"
alias ip="ip -color=auto"

alias e="$EDITOR"
alias v="$EDITOR"
alias adb="HOME="$XDG_DATA_HOME"/android adb"

# load modules
zmodload zsh/complist
autoload -U compinit && compinit -d "$XDG_CACHE_HOME"/zsh/zcompdump-"$ZSH_VERSION"
autoload -U colors && colors

# main opts
setopt append_history inc_append_history share_history # better history
# on exit, history appends rather than overwrites; history is appended as soon as cmds executed; history shared across sessions
setopt no_case_glob no_case_match # make cmp case insensitive
setopt globdots # include dotfiles
setopt extended_glob # match ~ # ^
setopt interactive_comments # allow comments in shell
unsetopt prompt_sp # don't autoclean blanklines
stty stop undef # disable accidental ctrl s

# history
HISTFILE="${XDG_CACHE_HOME:-${HOME}/.cache}/zsh/history"
HISTSIZE=1000
SAVEHIST=1000

# binds
bindkey "^a" beginning-of-line
bindkey "^e" end-of-line
bindkey "^j" backward-word
bindkey "^k" forward-word
# ctrl J & K for going up and down in prev commands
bindkey "^J" history-search-forward
bindkey "^K" history-search-backward

# prompt
PS1="%n:%F{green}%~%f/ $ "

# source zsh-syntax-highlighting
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
