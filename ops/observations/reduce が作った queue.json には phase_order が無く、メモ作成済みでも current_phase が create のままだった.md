---
description: ralph はキュー先頭の phase_order を見て次の段階を決めるが、reduce が作った queue.json にはそれが無く、17件ともメモ作成済みなのに current_phase が create のままだった。reflect の後処理で両方を手で直した。
category: process-gap
status: archived
observed: 2026-12-05
---

# reduce が作った queue.json には phase_order が無く、メモ作成済みでも current_phase が create のままだった

2026-12-05、claim-001〜017 を /reflect でつないだあと、キューを次の段階へ進めようとして2つのずれに気づいた。

- `ops/queue/queue.json` に `phase_order`（claim: create → reflect → reweave → verify）が無かった。ralph スキルはこれを見て次の段階を決めるので、無いと /ralph がうまく進まない可能性がある。
- reduce はメモを作り終えていたのに、17件とも `current_phase: "create"`、`completed_phases: []` のままだった。reduce スキルの定義どおり（作成は ralph 側が進める前提）だが、/ralph を通さずに対話で reduce → reflect と進めると、実態とキューがずれる。

今回の対応：`phase_order` を追加し、17件を `completed_phases: ["create", "reflect"]`、`current_phase: "reweave"` にした。

改善案：対話で /reduce したときは、メモ作成後に create を完了扱いにする（reduce スキルに後処理として書く）。キューの雛形に `phase_order` を最初から入れておく。

## 保管（2026-12-09）

/rethink で 案C（受信箱から直接 reduce したときの後処理を方法論メモにする） を提案したが、ユーザーの判断で実施せず保管に回した。同じ問題がまた起きたら status を pending に戻して再検討する。
