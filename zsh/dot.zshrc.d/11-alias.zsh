alias cp='cp -i'
alias mv='mv -i'

alias more='less'
alias tree='tree -N'

alias sort='LC_ALL=C sort'
alias uniq='LC_ALL=C uniq'

alias rsync='rsync -avh --progress --stats --no-o'
alias xargs='xargs -o'

[[ $commands[lsd] ]] && alias lsd='lsd -vN'
[[ $commands[duf] ]] && alias df='duf'

if [[ $commands[eza] ]]; then
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -l --icons --git --group-directories-first'
    alias la='eza -la --icons --git --group-directories-first'
    alias tree='eza --tree --icons'
fi

[[ $commands[bat] ]]     && alias cat='bat'
[[ $commands[dust] ]]    && alias du='dust'
[[ $commands[procs] ]]   && alias ps='procs'
[[ $commands[btm] ]]     && alias top='btm'
[[ $commands[lazygit] ]] && alias lg='LG_CONFIG_FILE="$HOME/.config/lazygit/config.yml" lazygit'
