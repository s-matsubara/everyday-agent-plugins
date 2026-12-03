![Morning light on a desk with coffee, a laptop showing code changes, a sketched commit graph, a marked-up draft, and an open book.](assets/everyday-agent-plugins.jpg)

<p align="center">
  <strong>Language:</strong>
  <a href="README.md">English</a> |
  <a href="README_ja.md">日本語</a>
</p>

# Everyday Agent Plugins

Everyday Agent Plugins is a collection of plugins for everyday work in Codex or Claude Code, so you can choose and install just the ones you need.

This repository distributes plugins in the [Agent Plugins v1](https://agent-plugins.org/) format for use with Codex and other compatible clients. The plugins are also available in the native Claude Code format.

## Plugins

| Plugin | What it does |
| --- | --- |
| [jujutsu](plugins/jujutsu/README.md) | Uses `jj` to inspect repositories and organize changes for review. Its command guard uses `jq` to detect raw Git commands. |
| [humanizer](plugins/humanizer/README.md) | Revises Japanese prose with Humanizer JA, then checks the draft for readability with yomiyasu. Install both community skills from the sources linked in the plugin README. |
| [pr-quality](plugins/pr-quality/README.md) | Writes or revises pull request descriptions. |
| [code-quality](plugins/code-quality/README.md) | Reviews inline comments when code changes, updates stale explanations, and removes comments that repeat the code. |
| [document-quality](plugins/document-quality/README.md) | Write and review software documentation, open source community docs, and workplace documents. |

## Installation

### Codex

Register the marketplace once.

```bash
codex plugin marketplace add s-matsubara/everyday-agent-plugins
```

Run the command for each plugin you want to install.

```bash
codex plugin add jujutsu@everyday-agent-plugins
codex plugin add humanizer@everyday-agent-plugins
codex plugin add pr-quality@everyday-agent-plugins
codex plugin add code-quality@everyday-agent-plugins
codex plugin add document-quality@everyday-agent-plugins
```

To update, run `codex plugin marketplace upgrade everyday-agent-plugins`, repeat the add command for the plugin, and open a new chat.

### Claude Code

Register the marketplace once.

```bash
claude plugin marketplace add s-matsubara/everyday-agent-plugins
```

Run the command for each plugin you want to install.

```bash
claude plugin install jujutsu@everyday-agent-plugins
claude plugin install humanizer@everyday-agent-plugins
claude plugin install pr-quality@everyday-agent-plugins
claude plugin install code-quality@everyday-agent-plugins
claude plugin install document-quality@everyday-agent-plugins
```

To update an installed plugin, run the update command in your shell. For example, to update `document-quality`:

```bash
claude plugin update document-quality@everyday-agent-plugins
```

Run `/reload-plugins` in an open Claude Code session to use the updated version.

## Usage

Include the skill name in your request. For example, use `$writing-pr-descriptions` in Codex to draft a pull request description for the current change.

| Codex | Claude Code |
| --- | --- |
| `$using-jujutsu` | `/jujutsu:using-jujutsu` |
| `$organizing-stacks` | `/jujutsu:organizing-stacks` |
| `$humanizer:humanizing-text` | `/humanizer:humanizing-text` |
| `$writing-pr-descriptions` | `/pr-quality:writing-pr-descriptions` |
| `$maintaining-comments` | `/code-quality:maintaining-comments` |
| `$authoring-documents` | `/document-quality:authoring-documents` |
| `$reviewing-documents` | `/document-quality:reviewing-documents` |

## License

[MIT License](LICENSE)
