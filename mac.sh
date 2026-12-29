#!/bin/bash
# Adds a small app that opens Claude Desktop with its own data folder, so a
# second account stays signed in next to the first.
#
#   bash mac.sh                  adds "Claude - Account 2"
#   bash mac.sh Work             adds "Claude - Work"
#   bash mac.sh --remove Work    removes that launcher, keeps its data
set -euo pipefail

remove=false
if [ "${1:-}" = "--remove" ]; then
  remove=true
  shift
fi
name="${1:-Account 2}"
pattern='^[A-Za-z0-9]+([ _-][A-Za-z0-9]+)*$'
if ! [[ "$name" =~ $pattern ]]; then
  echo "Use only letters and numbers in the name, with single spaces, - or _ between them." >&2
  exit 1
fi

folder="$HOME/ClaudeProfiles/$name"
launcher="$HOME/Applications/Claude - $name.app"

# Never replace or delete an app that this script did not make.
if [ -e "$launcher" ] &&
  ! osadecompile "$launcher/Contents/Resources/Scripts/main.scpt" 2>/dev/null | grep -qF "/ClaudeProfiles/$name\\\""; then
  echo "'$launcher' already exists and was not made by this script. Pick another name." >&2
  exit 1
fi

if $remove; then
  rm -rf "$launcher"
  echo "Removed the 'Claude - $name' launcher."
  if [ -d "$folder" ]; then
    echo "Its data is still in $folder. Delete that folder yourself if you no longer need it."
  fi
  exit 0
fi

if [ ! -d /Applications/Claude.app ] && [ ! -d "$HOME/Applications/Claude.app" ]; then
  echo "Claude Desktop was not found. Install it from https://claude.ai/download first." >&2
  exit 1
fi

mkdir -p "$folder" "$HOME/Applications"
if [ ! -e "$launcher" ]; then
  # -n starts a second copy. $HOME is filled in when the launcher runs.
  osacompile -o "$launcher" \
    -e "do shell script \"open -n -a Claude --args --user-data-dir=\\\"\$HOME/ClaudeProfiles/$name\\\"\""
fi
echo "Added 'Claude - $name' to $HOME/Applications. Open it and sign in with the other account."
