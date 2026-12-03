# Jujutsu

Use Jujutsu to inspect repositories with `jj` and organize mixed changes for review.

## Installation

[Installation instructions](../../README.md#installation)

## Included Skills

- `using-jujutsu`: use `jj` for repository inspection, change descriptions, diffs,
  history operations, bookmarks, fetch, and push workflows.
- `organizing-stacks`: reorganize mixed Jujutsu changes into review-ready units or
  user-approved change boundaries.

## Usage

| Codex | Claude Code |
| --- | --- |
| `$using-jujutsu` | `/jujutsu:using-jujutsu` |
| `$organizing-stacks` | `/jujutsu:organizing-stacks` |

## Hooks

At session start, the plugin checks the current directory and its ancestors for
a `.jj` directory. If it finds one, it prompts the agent to load the `using-jujutsu`
skill and check the working copy before editing.

The Git guard runs before Bash tool calls wherever the hook is active, including
outside `jj` repositories. It blocks commands it recognizes as direct Git
invocations, such as `git status` and `rtk git status`, and suggests a `jj`
alternative. The guard requires `jq`. If `jq` is missing, it reports that it
could not check the command and lets the call proceed.
