# Theme
ZSH_THEME="spaceship"

# Options
SPACESHIP_BATTERY_SHOW=false
SPACESHIP_PROMPT_ASYNC=false
SPACESHIP_PROMPT_ADD_NEWLINE=true # blank line between prompts — much easier to read

# Docker
SPACESHIP_DOCKER_SHOW=true
SPACESHIP_DOCKER_COLOR="cyan"

# Time
SPACESHIP_TIME_SHOW=true          # it's off by default!
SPACESHIP_TIME_COLOR="240"        # subtle gray so it doesn't distract
SPACESHIP_TIME_FORMAT="%T"        # 24h format (HH:MM:SS), or "%t" for 12h

# Directories
SPACESHIP_DIR_TRUNC=5             # only show last 5 directories (default is 3)
SPACESHIP_DIR_TRUNC_REPO=true     # truncate relative to git repo root
SPACESHIP_DIR_COLOR="69"
SPACESHIP_DIR_PREFIX=" 📂 "

# Git
SPACESHIP_GIT_PREFIX="em "        # or "⎇ " for a branch symbol
SPACESHIP_GIT_SYMBOL="⎇ "        # replaces the default  icon if your font doesn't support it
SPACESHIP_GIT_STATUS_SHOW=true
SPACESHIP_GIT_STATUS_PREFIX=" ["
SPACESHIP_GIT_STATUS_SUFFIX="]"
SPACESHIP_GIT_BRANCH_COLOR="49"
SPACESHIP_GIT_STATUS_UNTRACKED="?"
SPACESHIP_GIT_STATUS_ADDED="+"
SPACESHIP_GIT_STATUS_MODIFIED="!"
SPACESHIP_GIT_STATUS_DELETED="✘"
SPACESHIP_GIT_STATUS_STASHED="$"
SPACESHIP_GIT_STATUS_AHEAD="↑"
SPACESHIP_GIT_STATUS_BEHIND="↓"
SPACESHIP_GIT_STATUS_DIVERGED="⇕"
SPACESHIP_GIT_STATUS_COLOR="red"

# Node
SPACESHIP_PACKAGE_SHOW=true
SPACESHIP_PACKAGE_COLOR="blue"

# Execution time
SPACESHIP_EXEC_TIME_COLOR="yellow"
SPACESHIP_EXEC_TIME_ELAPSED=2      # show after 2s instead of default 5
SPACESHIP_EXEC_TIME_PREFIX="demorou "

# Char
SPACESHIP_CHAR_SYMBOL="⚡"
SPACESHIP_CHAR_SUFFIX=" "
SPACESHIP_CHAR_COLOR_SUCCESS="green"
SPACESHIP_CHAR_COLOR_FAILURE="red" # turns red on last command failure

# Google Cloud
SPACESHIP_GCLOUD_SHOW=true
SPACESHIP_GCLOUD_PREFIX="gcp "
SPACESHIP_GCLOUD_SYMBOL="☁️  "
SPACESHIP_GCLOUD_COLOR="26"

# AWS
SPACESHIP_AWS_SHOW=true
SPACESHIP_AWS_PREFIX="aws "
SPACESHIP_AWS_SYMBOL="☁️  "
SPACESHIP_AWS_COLOR="208"
SPACESHIP_AWS_SHOW_IDENTITY=false   # true also shows user/role (runs `aws sts` every prompt, slow)

# Google Cloud: show only the project (the upstream section prints "config/project").
# Spaceship skips its own section file when spaceship_gcloud is already defined.
spaceship_gcloud() {
  [[ $SPACESHIP_GCLOUD_SHOW == false ]] && return
  spaceship::exists gcloud || return
  local dir=${CLOUDSDK_CONFIG:-"$HOME/.config/gcloud"}
  [[ -f $dir/active_config ]] || return
  local cfg=${CLOUDSDK_ACTIVE_CONFIG_NAME:-$(head -n1 $dir/active_config)}
  local file=$dir/configurations/config_$cfg
  [[ -f $file ]] || return
  local project=$(sed -n 's/project = \(.*\)/\1/p' $file)
  [[ -n $project ]] || return
  spaceship::section \
    --color "$SPACESHIP_GCLOUD_COLOR" \
    --prefix "$SPACESHIP_GCLOUD_PREFIX" \
    --suffix "${SPACESHIP_GCLOUD_SUFFIX:-$SPACESHIP_PROMPT_DEFAULT_SUFFIX}" \
    --symbol "$SPACESHIP_GCLOUD_SYMBOL" \
    "$project"
}

# Hide sections inside some folders (and their subfolders): folder -> sections, space-separated.
# Entries live in private/*.zsh (sourced before this file): SPACESHIP_HIDE_IN[<dir>]="aws ..."
typeset -gA SPACESHIP_HIDE_IN

_spaceship_hide_by_dir() {
  local dir section var
  # Remember each section's configured SHOW value once, then restore it before applying rules
  for section in ${=SPACESHIP_HIDE_IN}; do
    var="SPACESHIP_${(U)section}_SHOW"
    (( ${+_spaceship_show_orig[$var]} )) || _spaceship_show_orig[$var]=${(P)var:-true}
    typeset -g $var=${_spaceship_show_orig[$var]}
  done
  for dir in ${(k)SPACESHIP_HIDE_IN}; do
    [[ $PWD == $dir || $PWD == $dir/* ]] || continue
    for section in ${=SPACESHIP_HIDE_IN[$dir]}; do
      typeset -g "SPACESHIP_${(U)section}_SHOW=false"
    done
  done
}
typeset -gA _spaceship_show_orig
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _spaceship_hide_by_dir
_spaceship_hide_by_dir
