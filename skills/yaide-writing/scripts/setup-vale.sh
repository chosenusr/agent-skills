#!/bin/sh
# Links the Slop style of this skill into the default styles folder of Vale.
# A project then needs only `BasedOnStyles = Slop` in its .vale.ini.
set -eu

here=$(cd "$(dirname "$0")" && pwd -P)
source_dir="$here/../vale/styles/Slop"

. "$here/find-vale.sh"

styles=$("$vale" ls-dirs | awk -F'|' '/^StylesPath/ { gsub(/^ +| +$/, "", $2); print $2 }')
if [ -z "$styles" ]; then
  echo "Could not read the default StylesPath from 'vale ls-dirs'." >&2
  exit 1
fi

target="$styles/Slop"
if [ -e "$target" ] && [ ! -L "$target" ]; then
  echo "$target exists and is not a link. Remove it first." >&2
  exit 1
fi

mkdir -p "$styles"
ln -sfn "$(cd "$source_dir" && pwd -P)" "$target"
echo "Linked $target -> $(cd "$source_dir" && pwd -P)"
