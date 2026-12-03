# Minimal Jujutsu Commands

This is a minimal command reference focused on situations where agents commonly
make incorrect assumptions.

## State Inspection and Review

- `--git`
  Show patches in Git style. This does not change contents or history. It can be
  used with `jj diff --git`, `jj show --git`, and `jj log --git`.

- `jj --config signing.behavior=drop <command>`
  Temporarily drop signing and rerun the same `jj` command when a verification
  command fails because of a signing error.

- `JJ_EDITOR=: jj <command>`
  A guard against opening an editor. Prefer non-interactive options such as
  `-m`, `--stdin`, and `--no-edit` first.

- `jj undo`
  Undo the previous operation. If a mutation such as `restore`, `split`,
  `squash`, or `rebase` has an unexpected result, consider this before adding
  more repair operations. After running it, confirm the state with `jj st` and
  any needed `jj diff` / `jj show`.

- `jj op log`
  Inspect operation history. Use it when you are not sure which operation to
  undo or need to inspect state from multiple steps ago.

- `jj st`
  Inspect working-copy status, the current change, parents, conflicts, and
  changed paths. Use `jj st <path>` to narrow by path.

- `jj diff --git`
  Inspect the current change as a unified Git-style diff. Prefer this for agent
  review. Use `jj diff --git -r <rev>` for a specific change. Use
  `jj diff --git --from <rev> --to <rev>` for range comparisons.

- `jj log`
  Inspect the change graph. Use a revset when scope matters. Use `jj log --git`
  to inspect graph and patches together. Use `jj diff --git` or `jj show --git`
  for focused patch review. Example: `jj log -r 'trunk()..@'`.

- `jj show`
  Inspect a change description and patch. Add `-r <rev>` for a specific change.
  Use `jj show --git` or `jj show --git -r <rev>` for review.

## Descriptions and Change Creation

- `jj desc -m "<type>: <summary>"`
  Set a description without opening an editor. Agents should prefer this. The
  `-m` message must be a one-line Conventional Commits message. The summary must
  be English, imperative, start lowercase, and be 50 characters or fewer. Do not
  add a body, changed-file list, bullets, line breaks, or parenthetical notes.
  Do not overwrite an existing description when it matches the change contents.
  Use `jj desc -r <rev> -m "<type>: <summary>"` for a specific change.

- `jj new`
  Create a new working-copy change on top of the current change. Use it when
  starting a new change boundary. Do not use it as a checkpoint, save point,
  progress marker, or substitute for committing after work is done. Agents
  should use `jj new -m "<type>: <summary>"` to set the description at the same
  time. Use `jj new --no-edit` when creating a change without editing it.

## Moving and Organizing Changes

- `jj split`
  Split one change into selected changes and remaining changes. Prefer this when
  splitting a change that contains multiple semantic units into review-ready
  units. When given a fileset, matching changes become the selected changes. By
  default, selected changes stay at the original revision position and remaining
  changes become a child change. Do not assume the selected changes remain in the
  current `@`. Use `jj split -r <rev> -m "<message>" <fileset>` when specifying a
  message. Use `--interactive` only when hunk-level selection is required.

- `jj squash`
  Move changes from one change into another, commonly from `@` into its parent.
  Do not move changes into pushed, shared, or public-bookmark changes. Use
  `jj squash -r <rev>` to specify the source. Use
  `jj squash --from <rev> --into <rev>` to specify both source and destination.
  Passing a path limits the operation to that path. If both source and
  destination have descriptions, an editor may open. Use
  `--use-destination-message` to avoid the editor and keep the destination
  description. After squashing, confirm that contents and description match with
  `jj show --git -r <dest>`. If needed, reset the description with
  `jj desc -r <dest> -m "<message>"`.

- `jj absorb`
  Move current edits into ancestor changes that touched the same lines. Do not
  move edits into pushed, shared, or public-bookmark changes. Review first, then
  confirm with `jj st`. Use `jj absorb --from <rev>` for the source and
  `jj absorb --into <revset>` for destination candidates.

- `jj restore`
  Restore paths or contents from another revision. Treat this as restoring the
  destination path or contents to the source state, not as a command for moving
  changes around. It can be destructive for the target paths, so make the scope
  explicit. Plain `jj restore <path>` restores the working copy from its parent.
  Use `jj restore --from <rev> --into <rev> <path>` to specify source and
  destination. Confirm that the path may disappear from the stack before using
  it. Do not use a pushed, shared, or public-bookmark change as the destination.

## Bookmarks and Git Interop

- `jj bookmark`
  Manage bookmarks. Use list, create, move, delete, and related subcommands as
  needed. Common examples: `jj bookmark list`,
  `jj bookmark create <name> -r @`, `jj bookmark move <name> --to @`.

- `jj git fetch`
  Fetch remote Git refs into the `jj` repository. Use
  `jj git fetch -b <branch>` to narrow by branch. Use
  `jj git fetch --remote <remote>` to specify the remote.

- `jj git push -b <bookmark>`
  Push a named bookmark. Use this only when the user explicitly asks and the
  bookmark points to the intended change. `-b` means `--bookmark`. Use
  `--remote <remote>` to specify the remote.
