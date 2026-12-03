#!/bin/sh

set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
hook="${script_dir}/block-git.sh"

assert_denied() {
  name=$1
  command=$2
  expected=$3
  output=$(
    jq -cn --arg command "$command" '{
      hook_event_name: "PreToolUse",
      tool_name: "Bash",
      tool_input: {command: $command}
    }' | "$hook"
  )

  printf '%s' "$output" |
    jq -e --arg expected "$expected" '
      .hookSpecificOutput.hookEventName == "PreToolUse" and
      .hookSpecificOutput.permissionDecision == "deny" and
      (.hookSpecificOutput.permissionDecisionReason | contains($expected))
    ' >/dev/null
  printf 'ok - %s\n' "$name"
}

assert_allowed() {
  name=$1
  command=$2
  output=$(
    jq -cn --arg command "$command" '{
      hook_event_name: "PreToolUse",
      tool_name: "Bash",
      tool_input: {command: $command}
    }' | "$hook"
  )

  test -z "$output"
  printf 'ok - %s\n' "$name"
}

assert_denied "status" "git status" "jj st"
assert_denied "diff in a chain" "echo ready && git diff --cached" "jj diff --git"
assert_denied "absolute git path" "sudo /usr/bin/git status" "jj st"
assert_denied "rtk git wrapper" "rtk git log -n 3" "jj log"
assert_denied "rtk proxy git wrapper" "rtk proxy git push origin main" "jj git push"
assert_denied "staging" "command git add ." "no staging area"
assert_allowed "Jujutsu Git interoperability" "jj git fetch"
assert_allowed "quoted Git text" "printf '%s\n' 'git status'"
assert_allowed "Git-like executable" "git-lfs version"
assert_allowed "non-Git Bash command" "echo ok"

assert_allowed "separator in single quotes" "printf '%s' 'Run checks; git status is read-only.'"
assert_allowed "separator in double quotes" 'echo "ready && git status"'
assert_allowed "escaped separator" 'echo ready \; git status'
assert_allowed "multiline quoted text" 'echo "ready
git status"'
assert_denied "command after quoted text" "echo 'ready; git status' && git tag --list" "jj tag list"
assert_denied "command substitution in double quotes" 'echo "$(git status)"' "jj st"
assert_denied "branch guidance" "git branch --list" "jj bookmark list"
