# Jujutsu Anti-Patterns

Read this before bringing Git habits into a `jj` repository.

## Do Not Operate From Git Assumptions

- Use `jj st`, not `git status`.
- Do not use `git add`. `jj` has no staging area.
- Do not reason in terms of `git commit`. The working copy is already a commit.
- Avoid raw `git checkout`, `git reset`, `git rebase`, and `git push`.
- Do not assume default `jj diff` output looks like Git output.

## Avoid Interactive Operations

- When a message flag exists, do not run commands that assume an editor.
- If an editor guard is needed, use `JJ_EDITOR=:` for that command.
- Treat interactive split / squash flows carefully.
- Choose an explicit non-interactive operation or stop and confirm.
- Do not use interactive conflict tools unless the user explicitly asks.
- Resolve conflicts by editing files directly, then confirm with `jj st`.

## Do Not Rewrite Existing Unrelated Changes

- Do not rewrite existing unrelated work to make the current task look cleaner.
- If unrelated changes already exist, preserve them and operate only on the task
  scope.
- Do not reuse the current `@` without comparing its description, diff, and the
  request.
- Do not use a described `@` for another artifact or purpose as a generic work
  area.
- When unsure, create a new described change instead of mixing work.
- Do not restore / squash / absorb files with unclear ownership.
- Stop and confirm when the target change or path cannot be made explicit.

## Do Not Replace User-Approved Boundaries

- Do not subdivide user-adopted change boundaries into internal agent subtasks
  or checkpoints.
- If the user instructs the agent to split changes along plan boundaries the
  agent proposed, preserve those boundaries.
- Do not run `jj new` as a checkpoint, save point, or progress marker.

## Do Not Rewrite Published Changes

- Do not squash / absorb into pushed, shared, or public-bookmark changes.
- Do not use a published change as the destination for `jj restore --into`.
- Consider rewriting published history only when the user explicitly permits it.
- Small fixes to published changes should usually be made as follow-up changes.

## Do Not Treat Bookmarks as Auto-Advancing Branches

- A bookmark is a named pointer, not an auto-advancing current branch.
- Creating a new change does not necessarily move the bookmark.
- When the user explicitly asks for a push, confirm where the bookmark points.
- Move a bookmark only when it is the intended sharing point.

## Do Not Push by Guessing

- Fetch may be reasonable as context inspection, but push is a publishing
  operation.
- Use `jj git push -b <bookmark>`, not raw `git push`.
