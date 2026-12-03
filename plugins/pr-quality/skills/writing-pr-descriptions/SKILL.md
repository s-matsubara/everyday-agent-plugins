---
name: writing-pr-descriptions
description: Writes or revises pull request descriptions that reduce reviewer cognitive load. Use when asked to draft, rewrite, improve, review, or update a PR body from code changes, commits, an issue or specification, or an existing PR description.
---

# PR Body Writer

## Goal

Write a PR description that reduces the mental work required to understand the
change and judge whether it is sound.

Minimize the reviewer's total cognitive effort. Keep the description no longer
than the review context requires, and include information only when the
context lookup, inference, or misunderstanding it prevents outweighs the
effort required to read it.

## Scope

- Write or revise the PR body. Do not change the title unless the user asks.
- Return a draft unless the user asks to update an existing PR.
- Treat publishing or updating a PR as an external write and perform it only
  when the request authorizes that action.
- Preserve existing images and information that cannot be reconstructed unless
  the user explicitly asks to remove them.

## Establish the Review Context

Determine the exact change under review. Inspect the net difference between the
PR base and head rather than narrating individual commits or the development
process. For a stacked PR, use its actual base rather than the repository's
default branch.

When no PR exists, use a comparison range supplied by the user or established
by reliable repository metadata. If exactly one comparison range cannot be
established, ask which range is intended before drafting the description.

Use the available evidence that affects review comprehension:

- the net code and documentation changes;
- the existing PR body;
- the repository's GitHub pull request template and its instructions;
- relevant issues, specifications, design records, or user-provided context;
- meaningful validation results and material limits on the available evidence.

When drafting before a PR exists, look for the repository's applicable GitHub
pull request template and its instructions.

Do not invent motivation, impact, validation, or reviewer expectations. When an
essential fact cannot be established, ask for it before drafting or publishing.
Omit absent optional information rather than placing authoring notes or
placeholders in the PR body.

## Draft the Body

Start from the information core below and assess each optional role independently.
Omitting one role does not remove the need to assess the others.

1. Start with only the reason for the change and the resulting state. If this
   gives the reviewer the necessary overview, add no account of major changes.
2. Add major changes when the underlying change becomes easier to understand as
   multiple resulting states. Group them by behavior, capability, or
   responsibility rather than by file or implementation step. Do not add an
   importance, background, or justification explanation to each change. Treat
   test coverage as evidence rather than a major change unless changing the
   validation system is itself part of the PR's goal.
3. Add review focus only when a substantive logic change independently requires
   deeper validity review. A substantive change to core decision logic or a
   non-obvious constraint or tradeoff actually accepted to meet a requirement
   may qualify. Relative importance within the PR, diff size, file count,
   generic risk, or helping the reviewer find changed code does not qualify.
   State the changed implementation target and its concrete basis briefly,
   without expanding into background or defense. Restating required behavior
   alone does not explain why this implementation needs deeper review. Omit
   review focus when no change qualifies.
4. Add completed evidence, material evidence limits, scope, or references only
   when they are needed for review judgment or prevent more misunderstanding
   than they cost to read.

Select these roles from the change before drafting prose. Decide whether major
changes are needed from the value of understanding multiple resulting states,
not from how much detail can fit in an overview sentence.

Then place the selected roles in the project-provided template without changing
the selection based on its number of sections. Preserve required sections,
fields, comments, and form structure, and use each section for its stated role.
Within a single free-form section, keep the roles distinguishable with the
lightest useful structure: overview prose, a list for parallel major changes,
and a separate paragraph or brief label for review focus or evidence when
included. Do not move information into another role merely to fill a section.
Leave a required section empty when no supported information exists unless its
instructions require an explicit value. Add a subsection only when it reduces
reading effort, not merely to represent a role.

Build from the information core rather than drafting a comprehensive account
and shortening it afterward. Do not impose headings or an order beyond what the
project template and the selected content require.

## Desired State

Choose the structure and level of detail that best achieve all of the following
for the target reviewer and the specific change:

- Do not restate what the reviewer already has: what the diff and the commit
  list show, or a decision, constraint, or scope already agreed in a linked
  issue or an earlier pull request. Point to that context instead.
- Work the change does not include gives the reviewer nothing to judge, whether
  it is deferred to a later pull request, blocked on an undecided external
  dependency, or deliberately left unimplemented. Keep it out of the reason,
  major changes, review focus, and evidence. Include it only when stating it
  prevents more misreading or searching than it costs, and then as scope,
  separate from information serving other purposes.
- Do not present work the author will complete later or conditions that will
  hold only in the future as points for the reviewer to verify when the current
  change does not let the reviewer judge them.
- The description presents the final net change without abandoned attempts or
  development history that no longer affects review.
- Terms identify one intended concept. Use terminology already shared by the
  target reviewers or defined by the application's authoritative references;
  do not explain that knowledge again without a review need, or replace
  established terms with private shorthand.
- Identify a function, responsibility, or component by its meaning when that is
  needed to understand the change. Do not add this information merely to guide
  the reviewer to changed code, and do not use code identifiers as a substitute
  for meaning that is not shared knowledge.
- Use the same term for the same concept throughout the description so the
  reviewer does not have to reinterpret or remap its meaning while reading.
- Evidence lets the reviewer understand what completed checks have established
  and any limits that materially affect review judgment, without sorting through
  low-value execution history. Planned verification is not evidence; do not
  present it as a validation item. When a template's validation section has only
  future checks available, apply the empty-section rule above. State a material
  limit as what the available evidence does not establish, rather than as work
  to perform later. Do not infer a material limit merely because a check is
  unavailable or has not run; include it only when the inspected sources show
  that it constrains review judgment. Include validation information only when
  it tells the reviewer something beyond the status already visible from
  standard CI.
- References provide optional detail without making the basic meaning of the
  description depend on opening them.

## Review the Draft

Before returning or publishing the description, assess it as a reviewer who did
not participate in the implementation:

- Can the reviewer state why the change exists and what state it produces?
- Does every selected role meet its inclusion condition without repeating
  information the reviewer already has?
- Has omitting a role forced avoidable lookup, guessing, or reinterpretation?
- Did template placement keep the selected roles distinguishable?
- Is work outside the change, including future work, absent from the reason,
  major changes, review focus, and evidence?
- Does validation contain only completed evidence and material limits supported
  by the inspected sources?
- Are the described behavior and evidence supported by the inspected sources?

Revise the draft when an answer exposes avoidable reviewer effort. Do not add
text merely to satisfy the questions.

## Reduce the Draft

Treat the completed body as text received for revision rather than as your own
output.

Judge each sentence, list item, and section against the inclusion conditions in
Draft the Body. Delete it when you cannot name the lookup, inference, or
misunderstanding it prevents. Deleting an element is the expected outcome of
this step, not a failure of the draft.

Then rewrite what remains in minimal wording. Preserve necessary meaning, the
distinctions between information roles, and required template structure.

## Output

After resolving any essential missing context, produce only the PR body or
perform the explicitly requested PR-body update. Use Markdown only where its
structure reduces reading effort. Omit commentary about the writing process and
claims unsupported by the review context.
