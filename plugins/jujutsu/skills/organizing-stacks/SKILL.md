---
name: organizing-stacks
description: Use when reorganizing Jujutsu changes into review-ready units or user-approved boundaries from a mixed working copy or an existing stack, such as splitting mixed changes, folding follow-up fixes, or reordering changes.
license: MIT
---

# Organizing Stacks

## Purpose

Use this skill to reorganize a chronological Jujutsu change stack into
review-friendly semantic units or into the boundaries adopted by the user.

Follow the `using-jujutsu` skill for the basic `jj` workflow, command policy, and
completion checks.

## When to Use

- When changes accumulated by agent work need to be organized by feature or
  purpose.
- When follow-up fixes should be folded into the change that originally added
  that feature.
- When one change mixes fixes for multiple purposes and is hard to review as a
  unit.
- When the whole stack needs its granularity and order cleaned up before push or
  review.

Example:

```text
before: create A -> create B -> fix A -> fix A and B
after:  add feature A -> add feature B
```

## Preconditions

- Use this skill after artifact creation or content changes are complete.
- Do not start new artifact review, implementation review, fixes, or additions
  from this skill.
- If stack organization reveals that an artifact or implementation needs a fix,
  stop organizing the stack, complete that fix, and organize again afterward.

## Scope

- Treat the organization target as an explicit revset / change set, not as a
  bookmark.
- A bookmark is only a clue for inferring the target range.
- For shared or protected bookmarks such as `main`, `production`, or `release`,
  normally target only the unpublished range:
  `<bookmark>@origin..<bookmark>`.
- When organizing the current work stack, consider `<base>@origin..@` if `@` is a
  work change, and `<base>@origin..@-` if `@` is an empty next-work change.
- For work outside `main` or branches without bookmarks, decide the target range
  from the purpose, tip change, or revset named in the request.
- Do not rely only on `jj log` to determine remote bookmark positions. Use
  `jj bookmark list` when needed.
- If the graph branches, explicitly decide whether sibling branches or common
  ancestors are in scope.
- Do not rewrite a change that is the base for multiple lines of work without
  confirmation.

## Decision Criteria

- One change should represent one reviewable purpose.
- Prioritize boundaries the user adopted as change-splitting units as
  review-ready units.
- Boundary names are not fixed. Treat stage, step, phase, layer, task,
  milestone, unit, lane, and project-specific labels the same way.
- If an agent proposed plan boundaries and the user instructed the agent to split
  changes along those boundaries, treat them as user-approved boundaries.
- Fold later fixes into the original change when they have the same purpose.
- When purposes differ, split by review unit rather than chronology.
- When a user-approved boundary exists, do not subdivide it merely for internal
  agent subtasks, checkpoints, or implementation convenience.
- If a user-approved boundary seems to need merging or splitting, state the
  reason before doing it.
- Leave changes in place when they cannot be classified, and report them as
  questions.

## Choosing Commands

- Before moving the working-copy position for organization, consider whether it
  is more natural to edit in the current `@` and then use `jj split`.
- Prefer `jj split` when one change contains multiple semantic units.
- By default, `jj split` leaves selected changes at the original revision
  position and moves remaining changes into a child change. Do not assume the
  selected changes remain in the current `@`.
- Consider `jj squash --from <rev> --into <rev>` when moving the contents of one
  change into another change where they clearly belong.
- Consider `jj rebase` when changing parent-child relationships or order in the
  stack.
- Treat `jj restore --from <rev> --into <rev> <path>` as restoring the
  destination revision's path or content to the source revision's state. Do not
  use it to park changes in another change.
- If out-of-scope changes must be preserved, prefer operations that keep changes
  present, such as `split`, `squash`, or `rebase`, instead of deleting them with
  `restore`.
- Leave out-of-scope changes as the final working-copy change when needed. Do
  not force them into a sibling branch.

## Do

- State the target revset / change set for organization.
- Decide which semantic unit each change should ultimately belong to.
- Move follow-up fixes into the target change when they belong to the same
  semantic unit.
- Split changes that contain multiple semantic units.
- When user-approved boundaries exist, move changes into the changes that
  correspond to those boundaries.
- Confirm that each change description matches its contents.
- Confirm that the post-organization `@` is empty or contains only out-of-scope
  changes.

## Completion Conditions

- Review-ready changes are on the parent side of `@`, and each description
  matches its contents.
- If there are no out-of-scope changes, finish on an empty `@`.
- Leave a final `@` containing out-of-scope changes only when such changes
  exist.
- Confirm with `jj st` that `@` is empty or contains only out-of-scope changes.
- Confirm with `jj log` that the organized stack is in the intended order.

## Do Not

- Move unclear changes by guesswork.
- Force unrelated changes into one change.
- Replace user-approved boundaries with internal agent subtasks or checkpoints.
- Add large implementation changes unrelated to review-unit organization.
- Start new artifact or implementation review/fix work while organizing the
  stack.
- Enter shared bases or out-of-scope branches without making the range explicit.
