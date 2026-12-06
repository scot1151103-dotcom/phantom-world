---
description: /verify で17件を js-yaml で読んだところ、先頭が @ の description と、途中に「paths の後のコロンと空白」を含む description の2件が構文エラーになった。引用符なしで書く今のやり方では、コード由来の文字が入ると起きやすい。
category: friction
status: pending
observed: 2026-12-05
---

# description が @ で始まるか途中にコロンと空白を含むと YAML として読めなくなる

2026-12-05 の /verify で、`メモ/` の17件のフロントマターを YAML パーサー（js-yaml）で読んだところ、次の2件が構文エラーになった。

- `@import で CLAUDE.md を分割してもコンテキストの消費量は減らない`：description が `@path で…` と `@` で始まっていた（`@` は YAML の予約文字で、引用符なしの値の先頭に置けない）
- `rules フォルダのルールに paths を書くと該当ファイルを扱うときだけ読み込まれる`：description の途中に `paths: "src/api/**/*.ts"` があり、`: ` がキーと値の区切りとして読まれた

どちらも description 全体をシングルクォートで囲んで直した（文面は変えていない）。Obsidian のプロパティ表示や、YAML を読むスクリプト・hook では、このようなメモの項目がまるごと読めなくなるおそれがある。

CLAUDE.md や Claude Code についてのメモでは、`@`、`: `、` #`、`*` などコード由来の文字が description に入りやすい。考えられる対応：

- `/reduce` で description を書くとき、これらの文字を含む場合は引用符で囲む決まりにする
- 値は常に引用符つきで書く、と manual や templates に明記する
- `/validate` や hook で、Grep だけでなく YAML として読めるかも確かめる

なお、この観察メモのファイル名を最初「: 」を含む形で保存しようとして Windows で失敗した。ファイル名に使えない文字（CLAUDE.md 第4章）はタイトルにも入れないよう注意がいる。

どれにするかは `/rethink` で判断したい。
