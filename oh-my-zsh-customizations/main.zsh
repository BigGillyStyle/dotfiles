# You can put files here to add functionality separated per file, which
# will be ignored by git.
# Files on the custom/ directory will be automatically loaded by the init
# script, in alphabetical order.

# For example: add yourself some shortcuts to projects you often work on.
#
# brainstormr=~/Projects/development/planetargon/brainstormr
# cd $brainstormr
#

# aliases
alias dc='docker compose'
alias ni='npm install'
alias gb='git --no-pager branch'

# exports
export EDITOR='vim';
export ENABLE_LSP_TOOL=1
export POSTHOG_CLI_HOST="https://us.posthog.com"
export POSTHOG_CLI_PROJECT_ID=499486
export PATH=$PATH:$HOME/go/bin
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

# functions
function gac() {
  git add --all
  git commit -m "$1"
}

function gacp() {
  git add --all
  git commit -m "$1"
  git push
}

function gpr() {
  git pull
  git remote prune origin
}

function gpri() {
  git pull
  git remote prune origin
  npm install
}

approve-merge() {
  if [ -z "$1" ]; then
    echo "usage: approve-merge <pr-number>" >&2
    return 1
  fi
  gh pr review "$1" --approve && gh pr merge "$1" --auto
}
