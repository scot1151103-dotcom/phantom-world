---
description: 作業タスクの一覧
---

# タスク

## 進行中

## 待機中
- [ ] この Vault の CLAUDE.md を `/context all` と `/doctor prompt-audit` で点検し、読み込み状況・行数・矛盾を確かめる（出典：[[CLAUDE.md の指示が守られないときは読み込み・曖昧さ・矛盾の順に切り分ける]]、2026-12-05 追加）
- [ ] Vault の「自動処理の対象外」ルールを `.claude/rules/` のパス指定ルールへ分離できるか試す（出典：[[rules フォルダのルールに paths を書くと該当ファイルを扱うときだけ読み込まれる]]、2026-12-05 追加）

## 完了
- [x] 「git を使わない」を `.claude/settings.json` の `permissions.deny` で強制する（2026-12-05 完了。Bash・PowerShell の両方で止まることを確認）
- [x] 「保護パスに触れない」を強制する。Vault 直下のファイル（拡張子指定）と obsidian/ を `permissions.deny` で禁止（2026-12-05 完了。ask は自動モードで確認が出なかったため deny を採用。hook は不要だった。触らせたいときは deny を一時的に外す）
- [x] グローバル `~/.claude/CLAUDE.md` と Vault の CLAUDE.md で重複しているルールを整理する（出典：[[CLAUDE.md に矛盾する指示があると Claude はどちらかを任意に選んでしまう]]、ops/observations の重複の観察、2026-12-05 追加）（2026-12-10 完了。重複は残して CLAUDE.md 第0章に明記し、作業フォルダの食い違いを解消）
