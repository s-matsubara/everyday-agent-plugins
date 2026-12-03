#!/bin/sh

set -eu

deny() {
  jq -cn --arg reason "$1" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: $reason
    }
  }'
}

if ! command -v jq >/dev/null 2>&1; then
  printf '%s\n' \
    '{"systemMessage":"jujutsu could not check the Bash command because `jq` is not installed."}'
  exit 0
fi

input=$(cat)
shell_command=$(
  printf '%s' "$input" |
    jq -er 'select(.tool_name == "Bash") | .tool_input.command | strings' \
      2>/dev/null || true
)

if [ -z "$shell_command" ]; then
  exit 0
fi

# Split at shell operators outside quotes. Inside command substitutions,
# track the surrounding quote so parsing resumes when the substitution ends.
command_segments() {
  awk -v single="'" '
    function boundary() { print segment; segment = "" }
    {
      for (i = 1; i <= length($0); i++) {
        c = substr($0, i, 1)
        following = substr($0, i + 1, 1)
        if (c == "\\" && quote != single) {
          if (!following) break
          if (!quote || index("\\\"$`", following)) {
            segment = segment (following ~ /[[:space:];&|()]/ ? "_" : following)
            i++
            continue
          }
        }
        if (quote != single && ((c == "$" && following == "(") || (c == "`" && ender[depth] != "`"))) {
          boundary()
          saved_quote[++depth] = quote
          ender[depth] = c == "$" ? ")" : "`"
          quote = ""
          if (c == "$") i++
        } else if (depth && c == ender[depth] && (!quote || (c == "`" && quote != single))) {
          boundary()
          quote = saved_quote[depth--]
          segment = "_"
        } else if (quote) {
          if (c == quote) quote = ""
          else segment = segment (c ~ /[[:space:];&|()]/ ? "_" : c)
        } else if (c == single || c == "\"") {
          quote = c
        } else if (c ~ /[;&|()]/) {
          boundary()
          if (c == "(" && depth) {
            saved_quote[++depth] = ""
            ender[depth] = ")"
          }
        } else {
          segment = segment c
        }
      }
      if (i <= length($0)) next
      if (quote) segment = segment "_"
      else boundary()
    }
    END { boundary() }
  '
}

git_executable='((command|sudo)[[:space:]]+)?([^[:space:];&|()]+/)?git([[:space:]]|$)'
rtk_git='rtk([[:space:]]+proxy)?[[:space:]]+git([[:space:]]|$)'

shell_command=$(printf '%s\n' "$shell_command" | command_segments |
  grep -Em 1 "^[[:space:]]*($git_executable|$rtk_git)" || true)
if [ -z "$shell_command" ]; then
  exit 0
fi

guidance='Use the `using-jujutsu` skill and an equivalent `jj` command instead.'

if printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+status([[:space:]]|$)'; then
  guidance='Use `jj st` instead of `git status`.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+diff([[:space:]]|$)'; then
  guidance='Use `jj diff --git` instead of `git diff`.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+log([[:space:]]|$)'; then
  guidance='Use `jj log` instead of `git log`.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+show([[:space:]]|$)'; then
  guidance='Use `jj show --git` instead of `git show`.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+add([[:space:]]|$)'; then
  guidance='Jujutsu has no staging area. Use `jj st` and `jj diff --git` to inspect the working-copy change.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+commit([[:space:]]|$)'; then
  guidance='The Jujutsu working copy is already a commit. Use `jj desc -m "<message>"`, then `jj new -m "<message>"` for the next change.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+branch([[:space:]]|$)'; then
  guidance='Use `jj bookmark list`, `jj bookmark create`, or `jj bookmark move` for Git branches.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+tag([[:space:]]|$)'; then
  guidance='Use `jj tag list` to list tags. See `jj tag --help` for other tag operations.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+fetch([[:space:]]|$)'; then
  guidance='Use `jj git fetch` instead of `git fetch`.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+push([[:space:]]|$)'; then
  guidance='Use `jj git push -b <bookmark>` only when the user explicitly requests a push.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+(checkout|switch)([[:space:]]|$)'; then
  guidance='Use Jujutsu change navigation such as `jj new` or `jj edit`; inspect bookmarks before choosing the equivalent operation.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+rebase([[:space:]]|$)'; then
  guidance='Use `jj rebase` after confirming the exact revisions and intended graph change.'
elif printf '%s\n' "$shell_command" | grep -Eq 'git[[:space:]]+reset([[:space:]]|$)'; then
  guidance='Use `jj restore` for content changes or `jj undo` for an unintended Jujutsu operation; inspect the current state first.'
fi

deny "Raw Git commands are blocked by jujutsu. ${guidance}"
