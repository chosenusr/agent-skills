#!/bin/sh
# Sourced by the other scripts. Sets $vale to the Vale executable or exits with 127.

yaide_vale="$HOME/Library/Application Support/yaide/tools/vale/current/vale"

if command -v vale >/dev/null 2>&1; then
  vale=$(command -v vale)
elif [ -x "$yaide_vale" ]; then
  vale=$yaide_vale
else
  echo "Vale is not installed. See https://vale.sh/docs/install" >&2
  exit 127
fi
