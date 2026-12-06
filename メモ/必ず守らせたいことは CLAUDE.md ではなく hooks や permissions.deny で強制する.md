---
description: CLAUDE.md は強制される設定ではなく文脈なので、曖昧・矛盾した指示は守られないことがある。必ず止めたい操作は PreToolUse hook、技術的な禁止は settings の permissions.deny で行う。
topics: ["[[CLAUDE.md の書き方]]"]
試した日: 2026-12-05
結果: うまくいった
関連メモ: ["[[CLAUDE.md の内容はシステムプロンプトではなくユーザーメッセージとして渡されると公式ドキュメントにある]]", "[[複数手順の作業や一部フォルダ専用の指示は CLAUDE.md よりスキルやパス指定ルールに置く]]", "[[CLAUDE.md の指示は「2スペースでインデント」のように検証できる形で書く]]"]
tags: [Claude, CLAUDE.md, ClaudeCode]
出典: https://code.claude.com/docs/en/memory
---

# 必ず守らせたいことは CLAUDE.md ではなく hooks や permissions.deny で強制する

公式ドキュメントは、CLAUDE.md を「強制される設定ではなく、文脈（コンテキスト）」と位置づけている。Claude はたいてい CLAUDE.md の指示に従うが、指示が曖昧だったり矛盾していたりすると守られないことがある。つまり、CLAUDE.md に書いただけでは「絶対に起きない」保証にはならない。

そのため、破られると困ることは別の仕組みで強制する。

- **PreToolUse hook**：ツールが実行される前に呼ばれるスクリプト。条件に合う操作を止められる。「この操作の前に必ず確認する」「このフォルダへの書き込みを止める」といった、条件付きの制御に向く。
- **settings の `permissions.deny`**：特定のツールやコマンドを技術的に禁止する。「このコマンドは使わせない」といった単純な禁止に向く。

CLAUDE.md は、そうした強制の対象にならない「振る舞いの指針」に使う。役割を分けると、CLAUDE.md の中の「絶対に〜しない」系の指示を減らせ、本体も短くなる。

この Vault では「git を使わない」「保護パスに触れない」が CLAUDE.md と ops/config.yaml に書かれているが、`.claude/settings.json` に `permissions.deny` は無く、PreToolUse hook も無い。ルールの重要度と強制の仕組みが合っていない状態で、矛盾として記録した。

## 試した結果（2026-12-05）

この Vault の `.claude/settings.json` に次を追加し、「git を使わない」を `permissions.deny` で禁止した。

```json
"permissions": {
  "deny": ["Bash(git *)", "PowerShell(git *)"]
}
```

何も変更しない `git --version` で確かめた結果：

| 呼び方 | 結果 |
|---|---|
| Bash から `git --version` | 止められた（Permission ... has been denied） |
| PowerShell から `git --version` | 止められた |
| Bash から `/ucrt64/bin/git --version`（場所を直接書く） | 止められた |

- 設定を保存した直後から効いた。Claudian の再起動は不要だった。
- 場所を直接書いた呼び方も止まったが、`Bash(git *)` の規則に当たったのか、別の仕組み（実行モードの判定など）で止まったのかは確かめていない。
- 元に戻すには `permissions` の部分を消せばよい。
- その後（2026-12-06）、ユーザーの依頼で git を使う方針に変わったため、git の deny は外した。保護パスの deny は残している。

### 保護パス（Vault 直下のファイルと obsidian/）

1. 最初は「頼まれたときだけ触れる」に合わせて `permissions.ask: ["Edit(/*)", "Edit(/obsidian/**)"]` を試した。しかし確認画面が出ず、直下にテスト用ファイルが作られた（すぐ削除）。Claudian が自動で進めるモードで動いているためと考えられる。
2. `deny` に変えると止まった。ところが `Edit(/*)` は gitignore と同じ解釈で直下のフォルダにも当たり、`メモ/`・`ops/`・`.claude/` まで編集できなくなった。設定ファイルも直せなくなり、ユーザーに手で直してもらった。
3. 拡張子を指定する形に直して落ち着いた。

```json
"deny": ["Bash(git *)", "PowerShell(git *)", "Edit(/*.md)", "Edit(/*.pdf)", "Edit(/*.webp)", "Edit(/*.png)", "Edit(/*.jpg)", "Edit(/*.jpeg)", "Edit(/*.txt)", "Edit(/*.docx)", "Edit(/*.xlsx)", "Edit(/*.canvas)", "Edit(/*.base)", "Edit(/obsidian/**)"]
```

| 試したこと | 結果 |
|---|---|
| 直下に Write で書き込む | 止まった |
| obsidian/ に Write で書き込む | 止まった |
| Bash で直下のファイルを `rm` | 止まった |
| ops/observations/ に Write で書き込む | 書き込めた（意図どおり） |

- `Edit(...)` の deny は、Write・Edit だけでなく Bash のリダイレクトや `rm` にも効いた。そのため PreToolUse hook は作らなかった。
- 読み取りは止めていない（意図どおり）。
- リストにない拡張子の新しいファイルを直下に置いた場合は守られない。
- 直下のファイル（CLAUDE.md を含む）を触らせたいときは、ユーザーが deny の該当部分を一時的に外す。

---

資料: [[2026-12-05-claude-md-効果的な書き方]]

関連メモ:
- [[CLAUDE.md の内容はシステムプロンプトではなくユーザーメッセージとして渡されると公式ドキュメントにある]] -- CLAUDE.md が「文脈」にすぎないという根拠
- [[複数手順の作業や一部フォルダ専用の指示は CLAUDE.md よりスキルやパス指定ルールに置く]] -- 置き場所の使い分け全体の中での位置づけ
- [[CLAUDE.md の指示は「2スペースでインデント」のように検証できる形で書く]] -- 強制しない指示の守られ方を上げる方法

テーマ:
- [[CLAUDE.md の書き方]]
