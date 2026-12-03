# Jujutsu Workflow

Read this when recovering from mutations, moving fixes into existing changes, or
performing an explicitly requested push.

## Unexpected Mutations

If a mutation produces an unexpected result, undo the previous operation before
layering on more `restore` or rewrite operations.

```bash
jj undo
jj st
```

If you need to go back across multiple operations, inspect `jj op log` first and
identify the operation to undo. After undoing, confirm that changes from other
tasks that must not disappear are still present before resuming cleanup.

## History Organization

- Use `jj squash` only when combining changes makes one clear review unit.
- Consider `jj absorb` when the current fix clearly belongs to an earlier
  change.
- Do not perform broad history rewrites for small code-change requests.
- Use `$organizing-stacks` when splitting mixed-purpose changes or reordering an
  existing stack.

## When the User Explicitly Requests a Push

1. Confirm the state with `jj st`.
2. Inspect outgoing work with `jj log` and `jj diff --git` or `jj show --git`.
3. Confirm that the target bookmark points to the intended change.
4. Move or create the bookmark only when needed.
5. Push the named bookmark with `jj git push -b <bookmark>`.

A bookmark does not advance automatically like a Git branch.
