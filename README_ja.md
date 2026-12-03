![朝日が差す机に、コーヒー、コードの差分を開いたノートPC、手描きのコミットグラフ、赤入れした原稿、開いた本が並ぶ。](assets/everyday-agent-plugins.jpg)

<p align="center">
  <strong>Language:</strong>
  <a href="README.md">English</a> |
  <a href="README_ja.md">日本語</a>
</p>

# Everyday Agent Plugins

Everyday Agent Plugins は、Codex や Claude Code で日々の作業に使うプラグインを、必要なものだけ選んで導入できるコレクションです。

このリポジトリでは、[Agent Plugins v1](https://agent-plugins.org/) 形式のプラグインを配布しています。Codex などの対応クライアントで利用できます。Claude Code 向けには専用形式でも配布しています。

## プラグイン一覧

| プラグイン | できること |
| --- | --- |
| [jujutsu](plugins/jujutsu/README.md) | `jj` でリポジトリの状態を確認し、変更をレビューしやすい単位に整理します。Git コマンドの直接実行を検出するフックには `jq` が必要です。 |
| [humanizer](plugins/humanizer/README.md) | Humanizer JA が日本語の原文を1次推敲し、yomiyasu が1次推敲稿を読みやすく整えます。利用前に、プラグインの README にある配布元から両方のコミュニティスキルをインストールしてください。 |
| [pr-quality](plugins/pr-quality/README.md) | プルリクエストの本文を作成・推敲します。 |
| [code-quality](plugins/code-quality/README.md) | コードの変更に合わせてインラインコメントを見直し、古くなった説明を更新し、コードを言い換えただけのコメントを取り除きます。 |
| [document-quality](plugins/document-quality/README.md) | ソフトウェア文書、オープンソースのコミュニティ文書、業務文書を作成・レビューします。 |

## インストール

### Codex

初回にマーケットプレイスを登録します。

```bash
codex plugin marketplace add s-matsubara/everyday-agent-plugins
```

使いたいプラグインのコマンドを実行します。

```bash
codex plugin add jujutsu@everyday-agent-plugins
codex plugin add humanizer@everyday-agent-plugins
codex plugin add pr-quality@everyday-agent-plugins
codex plugin add code-quality@everyday-agent-plugins
codex plugin add document-quality@everyday-agent-plugins
```

更新するときは `codex plugin marketplace upgrade everyday-agent-plugins` を実行し、対象プラグインの追加コマンドをもう一度実行してから、新しいチャットを開きます。

### Claude Code

初回にマーケットプレイスを登録します。

```bash
claude plugin marketplace add s-matsubara/everyday-agent-plugins
```

使いたいプラグインのコマンドを実行します。

```bash
claude plugin install jujutsu@everyday-agent-plugins
claude plugin install humanizer@everyday-agent-plugins
claude plugin install pr-quality@everyday-agent-plugins
claude plugin install code-quality@everyday-agent-plugins
claude plugin install document-quality@everyday-agent-plugins
```

インストール済みのプラグインはシェルから更新できます。たとえば、`document-quality` を更新するには次のコマンドを実行します。

```bash
claude plugin update document-quality@everyday-agent-plugins
```

開いている Claude Code セッションに更新を反映するには、`/reload-plugins` を実行します。

## 使い方

依頼文にスキル名を添えてください。たとえば Codex では「`$writing-pr-descriptions` 今回の変更をもとに PR 本文を書いて」と依頼できます。

| Codex | Claude Code |
| --- | --- |
| `$using-jujutsu` | `/jujutsu:using-jujutsu` |
| `$organizing-stacks` | `/jujutsu:organizing-stacks` |
| `$humanizer:humanizing-text` | `/humanizer:humanizing-text` |
| `$writing-pr-descriptions` | `/pr-quality:writing-pr-descriptions` |
| `$maintaining-comments` | `/code-quality:maintaining-comments` |
| `$authoring-documents` | `/document-quality:authoring-documents` |
| `$reviewing-documents` | `/document-quality:reviewing-documents` |

## ライセンス

[MIT ライセンス](LICENSE)
