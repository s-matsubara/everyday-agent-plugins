---
name: using-jujutsu
description: Use when working in Jujutsu / jj repositories before edits and for version-control operations such as status, diff, change description, history editing, bookmarks, fetch, and push.
license: MIT
---

# Using Jujutsu

## Repository Policy

- If the current directory or one of its ancestors contains `.jj/`, treat it as
  a Jujutsu repository.
- In Jujutsu repositories, prefer `jj` for all version-control operations. Use
  `jj git ...` only when Git interop is required, and do not fall back to raw
  `git` commands.

## Mental Model

- `jj` has no staging area. The working copy is itself a commit, usually shown
  as `@`, and file edits are reflected directly in `@`.
- Commits are mutable. Edits and history operations can change both their
  contents and commit IDs.
- `jj new` does not finalize the current change. It creates a new working-copy
  change as a child of the current change.
- `jj new` is not a checkpoint, save point, or substitute for committing after
  work is done. Use it only when entering a new change boundary.
- Split work by the semantic unit represented by each change, not by staged
  snapshots or whether something has been "committed".
- A bookmark is a named pointer. It does not automatically move when a new
  change is created.

## Describe-First Workflow

1. Before editing files, inspect `@` with `jj st` and any needed `jj log`.
2. Compare the description, diff, and current user request for `@`.
3. Keep `@` only when it can be briefly explained as continued work on the same
   artifact or purpose. Do not use a described `@` that points to another
   artifact or purpose as a generic work area.
4. If `@` has another purpose, cannot be explained as the same purpose, or is
   ambiguous, choose the safer path and create a new change before editing with
   `jj new -m "<type>: <summary>"`. Changes that later prove to belong to the
   same purpose can be squashed when appropriate.
5. If `@` represents the current task and has an empty description, set it before
   editing with `jj desc -m "<type>: <summary>"`. Keep an existing description
   when it already matches the contents.
6. After editing, inspect the changes with `jj diff --git` and confirm with
   `jj st` that `@` contains only the current task.
7. Update the description with `jj desc -m "<type>: <summary>"` only when the
   work and description no longer match.

Descriptions must be one-line Conventional Commits messages. The summary must
be English, imperative, start lowercase, and be 50 characters or fewer. Do not
add a body, changed-file list, bullets, line breaks, or parenthetical notes.

## User-Approved Change Boundaries

- If the user specifies the units for splitting changes, prioritize those
  boundaries.
- Boundary names are not fixed. Treat stage, step, phase, layer, task,
  milestone, unit, lane, and project-specific labels the same once the user
  adopts them as change-splitting units.
- If an agent proposes plan boundaries and the user instructs the agent to split
  changes along those boundaries, treat them as user-approved boundaries.
- Do not run extra `jj new` commands inside a user-approved boundary merely for
  checkpoints, progress markers, or internal subtasks.
- Do not combine multiple user-approved boundaries into one change without
  confirmation.
- If a boundary seems to need adding or removing, state the reason before doing
  it. First consider whether the work fits an existing boundary.

## Safety Boundaries

- Make the target scope explicit. Do not operate on changes unrelated to the
  current task or files with unclear ownership.
- Do not change the order of existing changes unless the user explicitly asks.
- Do not rewrite pushed, shared, or public-bookmark changes.
- Push only when the user explicitly asks.
- Avoid editors and interactive UIs. Use message flags and other
  non-interactive options.
- If a mutation has an unexpected result, consider `jj undo` before layering on
  more repair operations.
- After changing history or working-copy state, confirm the result with `jj st`.
- If a verification command fails because of a signing error, retry with
  `jj --config signing.behavior=drop ...`.

## References

- Read [workflow.md](references/workflow.md) for recovery from mutations,
  history organization, and explicit push workflows.
- Read [anti-patterns.md](references/anti-patterns.md) before bringing Git
  habits into `jj`.
- Read [commands.md](references/commands.md) for the minimal command reference.
- Use `$organizing-stacks` when organizing mixed-purpose changes or an existing
  stack into review-ready units or user-approved boundaries.
