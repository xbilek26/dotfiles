case $- in
    *i*) ;;
      *) return;;
esac

HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=10000
HISTFILESIZE=20000

if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[32m\]\H\[\033[00m\]:\[\033[34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\H:\w\$ '
fi
unset color_prompt

alias vim='nvim'

export PATH="$HOME/.local/share/nvm/.nvm/versions/node/v20.20.1/bin:$PATH"
export EDITOR=nvim
export VISUAL=nvim
export PYTHONDONTWRITEBYTECODE=1

# if [[ $- == *i* ]] && [ -z "$TMUX" ] && [ -t 1 ]; then
#     if command tmux has-session 2>/dev/null; then
#         command tmux attach
#     else
#         command tmux new-session \; \
#         new-window "ssh obsahovka" \; \
#         select-window -t 2
#     fi
# fi
