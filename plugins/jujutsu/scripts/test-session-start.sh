#!/bin/sh

set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
hook="${script_dir}/session-start.sh"
temp_root=$(mktemp -d)
expected='This is a jj repository. You must load/use `$using-jujutsu` and run the pre-edit check before editing.'

cleanup() {
  rm -rf "$temp_root"
}
trap cleanup EXIT HUP INT TERM

assert_empty() {
  name=$1
  directory=$2
  output=$(cd "$directory" && "$hook")

  test -z "$output"
  printf 'ok - %s\n' "$name"
}

assert_loaded() {
  name=$1
  directory=$2
  output=$(cd "$directory" && "$hook")

  test "$output" = "$expected"
  if printf '%s' "$output" | grep -F '# jujutsu' >/dev/null; then
    return 1
  fi
  if printf '%s' "$output" | grep -F '## Describe-First Workflow' >/dev/null; then
    return 1
  fi
  if printf '%s' "$output" | grep -F '## 想定外の mutation' >/dev/null; then
    return 1
  fi
  printf 'ok - %s\n' "$name"
}

mkdir -p "${temp_root}/plain/nested"
assert_empty "non-Jujutsu directory" "${temp_root}/plain/nested"

mkdir -p "${temp_root}/workspace/.jj" "${temp_root}/workspace/nested/deeper"
assert_loaded "workspace root" "${temp_root}/workspace"
assert_loaded "nested workspace directory" "${temp_root}/workspace/nested/deeper"

mkdir -p "${temp_root}/git-only/.git/.jj" "${temp_root}/git-only/nested"
assert_empty ".git/.jj is not a workspace marker" "${temp_root}/git-only/nested"

jq -e '
  .hooks.SessionStart[0].matcher == "*" and
  .hooks.SessionStart[0].hooks[0].type == "command" and
  (.hooks.SessionStart[0].hooks[0].command | contains("session-start.sh"))
' "${script_dir}/../hooks/hooks.json" >/dev/null
printf 'ok - SessionStart hook configuration\n'
