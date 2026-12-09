---
description: ExcaliBrain の設定には方向ごとの言葉の一覧があり、初期設定は上が parent・up・origin、下が child・down・contributes to、左が friend・similar・supports、右が opposes・disadvantages・missing・cons など。大文字小文字は区別されず、自分が書きやすい言葉を足せる。話者は左に similar をよく使っている。
topics: ["[[Obsidian でのメモのつなぎ方]]"]
試した日: 2026-12-09
結果: 未検証
関連メモ: ["[[ExcaliBrain はリンクに親・子などの関係を書くと、リンク先を上下左右に並べて見せる]]", "[[リンクは線だけより向きあり、向きありより関係の意味つきの方が一目で分かる]]"]
tags: [Obsidian, ExcaliBrain, プラグイン]
出典: https://youtu.be/r0Y_Eh97sgg
---

# ExcaliBrain の上下左右に割り当てる言葉は設定で変えられ、similar や opposes のような意味で書ける

## 初期設定の言葉（公式仕様書で確認）
設定 → ExcaliBrain の設定を開いてスクロールすると、方向ごとの言葉の一覧がある（動画）。初期設定の中身は、公式仕様書の「Default Ontology」では次のとおり。

| 方向 | 初期設定の言葉 | 向いている関係 |
|------|---------------|----------------|
| 上（親） | Parent, Parents, up, u, North, origin, inception | 由来・出どころ・上位 |
| 下（子） | Children, Child, down, d, South, leads to, contributes to | 派生・具体例・下位 |
| 左（仲間） | Friends, Friend, similar, supports, alternatives, advantages | 仲間・似ているもの・支える根拠 |
| 右（反対） | opposes, disadvantages, missing, cons | デメリット・反対意見・欠けているもの |
| 前 | Previous, Prev, West, w, Before | 順番の前 |
| 次 | Next, n, East, e, After | 順番の次 |
| 非表示 | hidden | グラフから外す（関係ではない） |

- 大文字小文字は区別されない。空白はハイフンとして扱われる（仕様書）。
- 動画に映っていた `source` は初期設定に無い。動画の話者が自分で足したものと思われる（推測）。
- `parent` `child` と打つのが面倒、または自分の関係をもっと分かりやすく書きたいときに、ここへ言葉を足す（動画）。
- 話者は左に `similar` をよく使っている。

## 使い道の案（推測）
- この Vault なら、上に `topics`（メモが属する地図）を登録する、右に `opposes`（反対の結果になったメモ）を使う、などが考えられる。

## 未検証の点
- 日本語の言葉（例：`親::`、`反対::`）も登録できるかは不明。
- YAML の項目名（`topics` など）を登録して効くかは不明。ExcaliBrain を入れてから試す。
- 公式の確認先：https://github.com/zsviczian/excalibrain の EXCALIBRAIN_DETAILED_SPECIFICATION.md（更新日不明、確認日 2026-12-09、確信度：中。仕様書の概要では右側を「Next/Competing」と書いており、初期設定の一覧と食い違っている）

---

関連メモ:
- [[ExcaliBrain はリンクに親・子などの関係を書くと、リンク先を上下左右に並べて見せる]] -- 基本の書き方と導入手順
- [[リンクは線だけより向きあり、向きありより関係の意味つきの方が一目で分かる]] -- 言葉を選べることで関係の意味が細かく書ける

テーマ:
- [[Obsidian でのメモのつなぎ方]]
