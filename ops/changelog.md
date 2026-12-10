---
description: 運用の仕組み（hook・スキル・雛形・設定）を変えた記録。新しいものを上に書く
---

# 変更履歴

## 2026-12-10 derivation.md の「処理」の値を config に合わせた
- 変更：`ops/derivation.md` の構成の次元の表で、処理 (Processing) の位置を `standard` から `moderate`（処理の深さ `processing.depth` は standard）に直した
- 理由：`ops/config.yaml` と `ops/derivation-manifest.md` の `dimensions.processing` は `moderate`。derivation.md だけが処理の深さの言葉（standard）で書いており、/refactor がずれを「構成の変更」と取り違えるおそれがあった。実際の処理の深さ（`processing.depth: standard`）は変えていない
- 戻し方：git の履歴からこのコミットを戻す

## 2026-12-09 /refactor のファイル移動を Obsidian 経由に変更
- 変更：`.claude/skills/refactor/SKILL.md` の Phase 4「Folder migration」「Link updates」。`git mv` をやめ、`obsidian move`（ファイル）と `app.fileManager.renameFile`（フォルダ）を使うよう書き換えた
- 理由：Vault のルールでは移動・改名は Obsidian 経由（リンクが自動で直る）。`git mv` ではリンクが直らない

## 2026-12-09 スキルの git の説明を CLAUDE.md に合わせた（/rethink 案G）
- 変更：`.claude/skills/` の16スキルの「git は使わない：commit、git init、自動保存は行わない」の1行を、「書き込みのたびに自動でコミットされる。Edit や Bash だけで変えたときは最後に git add と git commit。git init と push は依頼されたときだけ」に置き換えた。`.claude/hooks/validate-note.sh` の説明文から「git は使わない」を外した
- 理由：CLAUDE.md 第0章と `ops/config.yaml`（`git.auto_commit: true`、2026-12-06 から）が正で、スキル側の説明が古いまま残っていた
- 戻し方：git の履歴からこのコミットを戻す

## 2026-12-09 YAML の再発防止（/rethink 案A）
- 追加：`.claude/hooks/check-yaml.sh`、`scripts/queries/yaml-check.js`、`scripts/queries/yaml-risky.sh`
- 変更：`.claude/settings.json`（PostToolUse に check-yaml.sh を追加。既存の validate-note.sh はそのまま）、`.claude/skills/verify/SKILL.md`（1行）、`templates/メモ.md`・`地図.md`・`観察.md`・`資料.md`（`_schema.yaml_rule`）
- 理由：description の「: 」で YAML が壊れる問題が 12-05 と 12-09 に再発し、警告が出なかった
- 戻し方：settings.json の check-yaml.sh の1行を外す
