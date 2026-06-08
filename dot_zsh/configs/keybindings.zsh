# give us access to ^Q (disable flow control). Guard on a tty: under p10k
# instant prompt stdin may not be a terminal during init, and an unguarded
# stty prints an "Inappropriate ioctl for device" error that p10k flags as
# console output during initialization.
[[ -t 0 ]] && stty -ixon

# vi mode
bindkey -v
bindkey "^F" vi-cmd-mode

# handy keybindings
bindkey "^A" beginning-of-line
bindkey "^E" end-of-line
bindkey "^K" kill-line
bindkey "^R" history-incremental-search-backward
bindkey "^P" history-search-backward
bindkey "^Y" accept-and-hold
bindkey "^N" insert-last-word
bindkey "^Q" push-line-or-edit
bindkey -s "^T" "^[Isudo ^[A" # "t" for "toughguy"
