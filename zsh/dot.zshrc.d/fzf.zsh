if (( ${+commands[fzf]} )); then
    source <(fzf --zsh)
    if (( ${+commands[fd]} )); then
        export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    fi
    if (( ${+commands[bat]} )); then
        export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}'"
    fi
fi
