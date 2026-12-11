---
description: CLAUDE.md は「強制される設定ではなく文脈」という公式の説明に対して、この Vault の最重要ルール（git を使わない、既存ノートに触れない）は CLAUDE.md と ops/config.yaml にしか書かれておらず、技術的な強制が無い。
category: tension
status: implemented
observed: 2026-12-05
---

# git 禁止と保護パスは CLAUDE.md に書かれているだけで permissions.deny や hook で強制されていない

## 食い違っていること

- **ルール側**：CLAUDE.md の「最優先ルール（必ず守る）」と第1章で、git を使わないこと、Vault 直下の既存ノート（日記・就職活動・履歴書・obsidian/・PDF など）に触れないことを定めている。`ops/config.yaml` にも `git.enabled: false` と `protected_paths` がある。
- **実態側**：`.claude/settings.json` には SessionStart と PostToolUse（メモの形式チェック）の hook しかなく、`permissions.deny` も PreToolUse hook も無い（2026-12-05 確認）。`protected_paths` はスキルが自分で読んで避ける前提の値で、技術的には何も止めていない。
- **調べた内容**：公式ドキュメントは、CLAUDE.md を「強制される設定ではなく文脈」とし、必ず止めたい操作は PreToolUse hook、技術的な禁止は `permissions.deny` で行うよう勧めている（[[必ず守らせたいことは CLAUDE.md ではなく hooks や permissions.deny で強制する]]）。

つまり、Vault で一番破られたくないルールほど、一番弱い仕組みで守られている。

## なぜ問題か

既存ノートは日記や就職活動の書類で、誤って編集・移動されると元に戻しにくい（git を使わないので履歴も無い）。指示が曖昧になったり、ほかの指示と食い違ったりしたときに、守られない可能性が残っている。

## 解消の候補

- `permissions.deny` で `Bash(git *)` などを禁止する
- PreToolUse hook で、Write / Edit / Bash の対象が `protected_paths` に当たるときに止める
- ただし hook で止めすぎると、ユーザーが明示的に頼んだときに既存ノートを扱えなくなる。「頼まれたときだけ触れる」という例外をどう扱うかを決める必要がある

`ops/tasks.md` の待機中に実装アイデアとして登録済み。

## 解消状況（2026-12-05）

- **git**：解消した。`.claude/settings.json` に `permissions.deny: ["Bash(git *)", "PowerShell(git *)"]` を追加し、Bash・PowerShell の両方で `git --version` が止まることを確かめた。
- **保護パス**：解消した。範囲は「Vault 直下のファイルすべてと obsidian/」とし、`permissions.deny` に `Edit(/*.md)`・`Edit(/*.pdf)` などの拡張子指定と `Edit(/obsidian/**)` を追加した。Write・`rm` のどちらも止まり、サブフォルダ（メモ/・ops/ など）は止まらないことを確かめた。
  - 「頼まれたときだけ触れる」は `permissions.ask` で実現する予定だったが、Claudian が自動で進めるモードでは確認が出なかったため、deny にした。触らせたいときはユーザーが deny を一時的に外す。
  - リストにない拡張子の新しいファイルは守られない。
- **残った食い違い**：`ops/config.yaml` の `protected_paths` は日記・就職関連・PDF・画像・obsidian/ だけで、CLAUDE.md 第1章の「Vault 直下の既存 .md すべて」より狭い。技術的な保護は settings 側で範囲全体をカバーしたが、config.yaml はスキルの動作に影響するため変更していない。

## 解消（2026-12-11）

「残った食い違い」を解消した。CLAUDE.md 第1章、`ops/config.yaml` と `ops/derivation-manifest.md` の `protected_paths` を、どれも「Vault 直下のファイルすべて（`/*`）と `obsidian/`」に揃えた。protected_paths を機械的に読むスクリプトは無く、スキルは文として参照するだけなので、範囲を広げても動作は壊れない。settings.json の deny は拡張子の列挙のままで、`.svg` など列挙外の拡張子は技術的には守られていない。
