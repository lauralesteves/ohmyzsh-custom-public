# Configs
alias zshconfig="zed ~/.zshrc ~/.oh-my-zsh/custom"
alias bashconfig="zed ~/.bashrc"
alias ohmyzsh="zed ~/.oh-my-zsh"
alias awsconfig="zed ~/.aws"

alias ll="ls -lgoh"
alias lla="ls -lgoha"

# neofetch was archived in 2024; fastfetch replaces it
(( $+commands[fastfetch] )) && alias neofetch='fastfetch'

# Folders
alias me="cd ~"
alias custom="cd ~/.oh-my-zsh/custom"
# pwd with the home folder shown as ~ (a separate name: Warp relies on the real pwd)
alias pwdh='print -r -- "${PWD/#$HOME/~}"'
alias pwc='print -rn -- "${PWD/#$HOME/~}" | pbcopy'
# Copy the current Finder folder path (pfd from the macos plugin) without the trailing newline
alias pfc='print -rn -- "$(pfd)" | pbcopy'

# Global pipe aliases (e.g. ps aux G docker, cat file L)
alias -g G='| grep --color=auto -i'
alias -g L='| less'
alias -g T='| tail -20'
alias -g NUL='> /dev/null 2>&1'

# System
alias msdn="sudo shutdown -h now"

# Node
alias npm-global="npm -g ls --depth=0"
alias npm-local="npm ls --depth=0"
alias yanr="yarn"

# Shortcuts to emoji
alias shrug="echo -n '¯\_(ツ)_/¯' | pbcopy"
alias lenny="echo -n '( ͡° ͜ʖ ͡°)' | pbcopy"
alias tableflip="echo -n '(╯°□°）╯︵ ┻━┻' | pbcopy"
alias gimme="echo -n '༼ つ ◕_◕ ༽つ' | pbcopy"
alias wut="echo -n 'ಠ_ಠ' | pbcopy"


# Codex
codex() {
  command codex --yolo "$@"
}

# Copy the frontmost Finder folder path (with ~) to the clipboard
alias cpf='cdf && print -rn -- "${PWD/#$HOME/~}" | pbcopy && cd - >/dev/null'
