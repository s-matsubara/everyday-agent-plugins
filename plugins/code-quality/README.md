# Code Quality

Code Quality provides a focused workflow for keeping necessary human-readable
inline comments accurate and maintainable as the code changes.

## Installation

[Installation instructions](../../README.md#installation)

## Included Skills

- `maintaining-comments` adds or retains human-readable inline comments only when they
  provide necessary information that code cannot express, reconciles comments
  affected by a change, and removes comments that repeat or contradict code.

The Skill does not govern public API documentation comments, machine-readable
directives, legal headers, or work-tracking comments such as TODO and FIXME.

## Usage

In Codex:

```text
$maintaining-comments
```

In Claude Code:

```text
/code-quality:maintaining-comments
```

## Additional Documentation

For the target state and evaluation criteria, read
[ideal-state.md](docs/maintaining-comments/ideal-state.md).
