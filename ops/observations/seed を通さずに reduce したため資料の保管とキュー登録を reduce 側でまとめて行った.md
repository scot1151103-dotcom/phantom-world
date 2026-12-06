---
description: 資料を /seed でキューに載せずに直接 /reduce したので、抽出タスク（extract）も next_claim_start も無く、資料の 保管/ への移動とキュー登録を reduce の後処理として手で行った。
category: process-gap
status: pending
observed: 2026-12-05
---

# seed を通さずに reduce したため資料の保管とキュー登録を reduce 側でまとめて行った

2026-12-05、`00_受信箱/2026-12-05-claude-md-効果的な書き方.md` を `/seed` を通さずに直接 `/reduce` で処理した。

本来の流れでは、`/seed` が資料を 保管/ に移し、キューに抽出タスクを登録し、メモ番号の開始値（next_claim_start）を決める。今回はそれが無かったため、次のことを reduce の後に手作業で補った。

- キューに「完了にすべき抽出タスク」が無いので、メモごとのエントリ（claim-001〜017）だけを追加した
- メモ番号は既存エントリが無いので 001 から始めた
- 資料の 保管/ への移動を reduce の最後に行った

困ったのは、どこまでが reduce の仕事でどこからが seed の仕事かが曖昧になること。手順として「受信箱から直接 reduce する場合の後処理」を reduce スキルか manual に書いておくか、reduce 実行時に seed を先に呼ぶようにするとよさそう。
