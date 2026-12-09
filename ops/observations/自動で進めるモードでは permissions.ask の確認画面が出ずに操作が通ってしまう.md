---
description: 保護パスを permissions.ask で守ろうとしたが、Claudian が自動で進めるモードで動いていたため確認が出ず、テスト用ファイルがそのまま作られた。同じパス指定でも deny なら止まった。
category: surprise
status: archived
observed: 2026-12-05
---

# 自動で進めるモードでは permissions.ask の確認画面が出ずに操作が通ってしまう

## 何が起きたか

`.claude/settings.json` に `"ask": ["Edit(/*)", "Edit(/obsidian/**)"]` を入れて、Vault 直下にテスト用ファイルを Write した。確認画面は出ず、ファイルが作られた（すぐ削除）。同じ規則を `deny` に移すと、Write・Bash のリダイレクト・`rm` のどれも止まった。

## どう困ったか

「頼まれたときだけ触れる」を確認画面で実現する案が使えず、例外の扱いが「deny を一時的に外す」という手作業になった。

## 何を変えるとよさそうか

- 確認が必要なルールは、このモードでは `ask` ではなく `deny` で書く。
- Claudian のモードを変えれば `ask` が効くかは未確認。確認画面がほかの操作にもどれだけ増えるかとあわせて、試す価値がある。
- 関連：[[必ず守らせたいことは CLAUDE.md ではなく hooks や permissions.deny で強制する]]

## 保管（2026-12-09）

/rethink で 案B（権限設定の教訓を方法論メモにする） を提案したが、ユーザーの判断で実施せず保管に回した。同じ問題がまた起きたら status を pending に戻して再検討する。
