#!/bin/sh

set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

find_jj_workspace() {
  directory=$PWD

  while :; do
    if [ -d "${directory}/.jj" ]; then
      printf '%s\n' "$directory"
      return 0
    fi

    parent=$(dirname -- "$directory")
    if [ "$parent" = "$directory" ]; then
      return 1
    fi
    directory=$parent
  done
}

workspace=$(find_jj_workspace || true)
if [ -z "$workspace" ]; then
  exit 0
fi

printf '%s\n' 'This is a jj repository. You must load/use `$using-jujutsu` and run the pre-edit check before editing.'
