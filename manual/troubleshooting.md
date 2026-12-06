---
description: よくある問題と対処
type: manual
generated_from: "arscontexta-0.8.0"
---
# トラブルシューティング

| 症状 | 原因 | 対処 |
|------|------|------|
| 孤立メモ（地図に載っていない） | 作成後に地図へ追加していない | `/reflect`、または `bash scripts/queries/orphan-memos.sh` で探して地図に追加 |
| リンク切れ | メモ名を変えた、存在しないメモへリンクした | リンク先を直す。`/verify` で検出 |
| 受信箱が溜まる | 処理していない | `/reduce` か `/pipeline` |
| 更新されていない古いメモ | 試した後に結果を追記していない | 結果を書く、`/reweave` |
| スキルが出てこない | 再起動前 | Claude Code（Claudian）を再起動 |
| 既存ノートが処理されそう | 対象範囲の指定漏れ | CLAUDE.md の第1章と `protected_paths` を確認。対象は 00_受信箱・メモ・地図・保管 のみ |
| スキーマ警告が出る | メモに必須項目が無い | `templates/メモ.md` に合わせて補う |

関連：[[meta-skills]]、[[configuration]]。 [[manual]] に戻る。
