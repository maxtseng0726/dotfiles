# .zshenv
# loaded always, for every invocation (login, interactive, non-interactive, script)

# Load local zshenv settings
[[ -r "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"

# trigger zimfw reload settings
if [[ ! ${ZDOTDIR:-${HOME}}/.zimrc -nt $HOME/.zshenv.local ]]; then
  touch ${ZDOTDIR:-${HOME}}/.zimrc
fi

# uv
export PATH="$HOME/.local/bin:$PATH"
