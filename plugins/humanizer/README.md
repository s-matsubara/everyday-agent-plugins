# Japanese Humanizer

1回の呼び出しで、日本語のAIっぽい言い回しを整えます。

## インストール

[インストール手順](../../README_ja.md#インストール)

### 依存スキル

このプラグインは、コミュニティが開発・公開する2つのオープンソーススキルを順に使います。利用前に、それぞれの配布元からインストールしてください。

1. [Humanizer JA](https://github.com/gonta223/humanizer-ja)（@SuguruKun_ai）が、原文を1次推敲し、日本語によくあるAI文体の癖を取り除きます。 [MITライセンス](https://github.com/gonta223/humanizer-ja/blob/main/LICENSE)
2. [yomiyasu](https://github.com/nanaism/yomiyasu)（@nanaism）が、1次推敲稿をもとに2次推敲し、読みやすく整えます。 [MITライセンス](https://github.com/nanaism/yomiyasu/blob/main/LICENSE)

## 同梱スキル

- `humanizing-text` は Humanizer JA と yomiyasu を順に呼び出し、日本語の文章を推敲します。

## 使い方

Codex では `$humanizer:humanizing-text`、Claude Code では `/humanizer:humanizing-text` で呼び出します。推敲する文章かファイル名を指定し、ファイルを更新する場合はその旨を伝えてください。

変更が1〜3件なら、各箇所の修正前と修正後を示します。4件以上をファイルに反映する場合は、書き込む前に一括反映の承認を求めます。すでに承認を得ている場合は、そのまま反映します。
