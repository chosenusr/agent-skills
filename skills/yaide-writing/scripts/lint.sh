#!/bin/sh
# Runs Vale with the Slop style of this skill.
# Usage: lint.sh <file-or-folder>...
set -eu

here=$(cd "$(dirname "$0")" && pwd -P)
vale_dir="$here/../vale"

. "$here/find-vale.sh"

if [ "$#" -eq 0 ]; then
  echo "usage: lint.sh <file-or-folder>..." >&2
  exit 2
fi

# A project with its own .vale.ini keeps its exclusions; the style comes from this skill.
dir=$(pwd -P)
while [ "$dir" != "/" ]; do
  if [ -f "$dir/.vale.ini" ]; then
    VALE_STYLES_PATH="$vale_dir/styles" exec "$vale" "$@"
  fi
  dir=$(dirname "$dir")
done

exec "$vale" --config "$vale_dir/vale.ini" "$@"
