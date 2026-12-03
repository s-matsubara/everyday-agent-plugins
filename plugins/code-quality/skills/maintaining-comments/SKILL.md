---
name: maintaining-comments
description: Controls human-readable inline comments in program source code by adding only information that code cannot express, maintaining comments affected by a change, and removing comments that repeat or contradict the code. Use when writing, modifying, refactoring, or reviewing program code where inline comments may be added, updated, or removed. Do not use for public API documentation comments, machine-readable directives, legal headers, or work-tracking comments such as TODO and FIXME.
license: MIT
---

# Code Comments

## Goal

Keep inline comments only when they give a future code changer information that
cannot be recovered reliably from the code and is necessary to make a safe
change.

An implementation with no inline comments is a valid result. Do not optimize
for comment count, comment density, or the appearance of documentation.

## Scope

Apply this Skill to human-readable comments attached to implementation details
such as expressions, branches, variables, blocks, and functions.

Do not evaluate or change these items merely to control inline-comment volume:

- public API documentation comments;
- formatter, linter, compiler, or code-generator directives;
- license or legally required headers;
- TODO, FIXME, and other work-tracking records;
- specifications or operational instructions that belong outside the code.

Those items follow their own contracts.

## Workflow

### 1. Inspect the change context

Read the target code and the existing comments whose meaning is affected by the
requested change. Identify the code behavior, external constraints, invariants,
and other sources that a future changer can reliably discover.

Respect the request's mutation boundary. Do not turn a local code change into a
repository-wide comment cleanup.

### 2. Prefer code as the explanation

Use names, types, structure, and control flow to express behavior that belongs
in the code. When a proposed comment only compensates for unclear code,
consider a local code improvement that stays within the authorized scope.

Do not introduce awkward abstractions, excessive indirection, or unnaturally
long names merely to avoid a comment.

### 3. Apply the admission gate

Add or retain an inline comment only when every condition holds:

1. Without it, a future changer has a realistic risk of making an incorrect
   change.
2. The information cannot be expressed more directly and maintainably in code,
   types, tests, configuration, or another reliably discoverable source.
3. Keeping the information next to the code makes it materially less likely to
   be missed.
4. The comment provides information different from what the code already says.
5. The comment's scope and the condition that would make it obsolete are clear.

Delete the comment or move the information to its proper owner when any
condition fails. Consolidate repeated comments unless duplication is required
to prevent the constraint from being missed at separate change points.

### 4. Write the comment

State the current constraint, invariant, exception, or non-obvious reason that
affects future changes. Useful subjects include:

- external system, protocol, or data-format constraints;
- business or security invariants;
- compatibility, ordering, precision, or performance requirements;
- why an apparently natural implementation is intentionally not used;
- intentionally unsupported cases and their boundaries.

Place the comment at the narrowest scope that cannot be mistaken for another
piece of code. Keep one maintainable source for a shared constraint and place
it where affected changers can reliably find it.

Use only the detail needed to identify the condition and its consequence. Do
not include:

- a prose restatement of the code;
- generic claims such as "for readability" or "for maintainability";
- request history, conversation context, prompts, or generation steps;
- chronological design history that is not needed for the next change;
- untracked future plans;
- values or procedural steps that change at the same rate as the code;
- rationale owned by an ADR or design document when it does not affect a local
  change decision.

Do not decide by a `why`-versus-`what` slogan. Judge whether the comment carries
necessary information that the code does not.

### 5. Reconcile existing comments

For code affected by the change, update or delete comments whose subject,
constraint, boundary, or reason changed. Do not leave a comment whose accuracy
cannot be established.

Do not broaden this check to untouched code unless the request includes that
cleanup or the current change directly invalidates a shared comment elsewhere.

### 6. Verify the result

Before finishing, confirm:

- every added or retained inline comment passes the admission gate;
- the code and affected comments agree;
- no comment repeats information that the code or a reliably discoverable
  source already provides;
- the change does not alter out-of-scope comment types merely to reduce volume;
- removing all proposed comments was accepted when none were necessary.

When the request is review-only, report actionable findings without editing the
code. When the request authorizes changes, apply the comment updates as part of
the requested code change.
