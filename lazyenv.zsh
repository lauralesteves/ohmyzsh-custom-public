# Lazy environment loader — defers slow tool init to ~2s after prompt via zinit
# Requires: zinit (https://github.com/zdharma-continuum/zinit)

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [[ -f "${ZINIT_HOME}/zinit.zsh" ]]; then
  source "${ZINIT_HOME}/zinit.zsh"
else
  return 0
fi

## == Tool Loaders =============================================================

# nvm — Homebrew on macOS, ~/.nvm elsewhere
_lazyenv_nvm() {
  # nvm.sh does not parse with the global alias G active
  setopt localoptions no_aliases
  export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
  local script
  for script in "$NVM_DIR/nvm.sh" /opt/homebrew/opt/nvm/nvm.sh /usr/local/opt/nvm/nvm.sh; do
    if [[ -s "$script" ]]; then
      source "$script" --no-use
      break
    fi
  done
}

# pyenv + virtualenv
_lazyenv_pyenv() {
  export PYENV_ROOT="${PYENV_ROOT:-$HOME/.pyenv}"
  [[ -x "$PYENV_ROOT/bin/pyenv" ]] && path=("$PYENV_ROOT/bin" $path)
  (( ${+commands[pyenv]} )) || return 0
  eval "$(command pyenv init - zsh)"
  if command pyenv commands 2>/dev/null | command grep -qx virtualenv-init; then
    eval "$(command pyenv virtualenv-init - zsh)"
  fi
}

# GVM (Go Version Manager)
_lazyenv_gvm() {
  if [[ -s "$HOME/.gvm/scripts/gvm" ]]; then
    source "$HOME/.gvm/scripts/gvm"
    (( ${+commands[go]} )) && path=("$(go env GOPATH)/bin" $path)
  fi
}

# SDKMAN
_lazyenv_sdkman() {
  export SDKMAN_DIR="${SDKMAN_DIR:-$HOME/.sdkman}"
  [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"
}

# Google Cloud SDK
_lazyenv_gcloud() {
  [[ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]] && source "$HOME/google-cloud-sdk/path.zsh.inc"
  [[ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]] && source "$HOME/google-cloud-sdk/completion.zsh.inc"
}

# Completions and hooks
_lazyenv_hooks() {
  (( ${+commands[direnv]} )) && eval "$(direnv hook zsh)"
  (( ${+commands[kubectl]} )) && eval "$(kubectl completion zsh)"
  [[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
}

## == Lazy Registration ========================================================

# SDKMAN and pyenv last, so their shims come first in PATH
for _tool in hooks gcloud gvm nvm sdkman pyenv; do
  zinit ice wait"2" lucid id-as"lazyenv-${_tool}" nocompile atload"_lazyenv_${_tool}; typeset -U path"
  zinit light zdharma-continuum/null
done
unset _tool
