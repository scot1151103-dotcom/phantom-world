---
description: 運用の仕組み（hook・スキル・雛形・設定）を変えた記録。新しいものを上に書く
---

# 変更履歴

## 2026-12-09 YAML の再発防止（/rethink 案A）
- 追加：`.claude/hooks/check-yaml.sh`、`scripts/queries/yaml-check.js`、`scripts/queries/yaml-risky.sh`
- 変更：`.claude/settings.json`（PostToolUse に check-yaml.sh を追加。既存の validate-note.sh はそのまま）、`.claude/skills/verify/SKILL.md`（1行）、`templates/メモ.md`・`地図.md`・`観察.md`・`資料.md`（`_schema.yaml_rule`）
- 理由：description の「: 」で YAML が壊れる問題が 12-05 と 12-09 に再発し、警告が出なかった
- 戻し方：settings.json の check-yaml.sh の1行を外す
