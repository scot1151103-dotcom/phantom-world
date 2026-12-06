---
description: 処理パイプライン、保守、セッションの進め方
type: manual
generated_from: "arscontexta-0.8.0"
---
# 作業の流れ

## 処理パイプライン
`/seed`（キュー化）→ `/reduce`（取り出す）→ `/reflect`（つなぐ）→ `/reweave`（見直す）→ `/verify`（確認）

まとめて行うなら `/pipeline [ファイル]` か `/ralph`。

## セッションのリズム
1. 把握：`self/` と `ops/` を読む。
2. 作業：メモを作る・つなぐ。
3. 保存：気づきを `ops/observations/`、矛盾を `ops/tensions/` に残す。

## 保守（条件ベース）
- 受信箱に5件以上 → `/reduce`
- 地図に載っていないメモが3件以上 → `/reflect`
- 観察10件以上・矛盾5件以上 → `/rethink`
- 結果が「未検証」のまま古いメモ → 試して結果を書く

便利な検索：`bash scripts/queries/failed-trials.sh`（失敗した試行）、`untested-memos.sh`、`orphan-memos.sh`。

関連：[[skills]]、[[configuration]]。 [[manual]] に戻る。
