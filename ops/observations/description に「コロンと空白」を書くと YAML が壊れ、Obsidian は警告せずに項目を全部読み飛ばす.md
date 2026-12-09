---
description: 2026-12-09、ExcaliBrain のメモの description に「parent の直後にコロン2つと空白」を含む文を引用符なしで書いたため、YAML の読み込みが失敗し、topics などすべての項目が Obsidian・Dataview・ExcaliBrain から見えなくなっていた。警告は出ず、ExcaliBrain の検証中に偶然見つかった。
category: friction
status: implemented
observed: 2026-12-09
---

# description に「コロンと空白」を書くと YAML が壊れ、Obsidian は警告せずに項目を全部読み飛ばす

## 何が起きたか

- 引用符なしの YAML の値の中に「コロン＋空白」があると、そこを新しい項目の区切りと見なして読み込みに失敗する。
- Obsidian はエラーを出さず、そのメモの YAML を空として扱う。地図（`topics`）にも、Dataview の検索にも、ExcaliBrain の関係にも出てこなくなる。
- Obsidian CLI の eval で、`メモ/`・`地図/`・`ops/` などの中の「先頭が --- なのに項目が1つも読めないファイル」を探すと、3件見つかった。
  - 今回の ExcaliBrain のメモと矛盾の記録（どちらも 2026-12-09 に修正済み）
  - `ops/observations/試した日が必須項目なので調べただけの未試行メモにも日付を入れる必要がある.md`（「結果: 未検証」を含んでいた。初回コミットからこの状態。2026-12-09 に「結果＝未検証」へ修正）

## なぜ見逃したか

- `/verify` やリンクの確認は、ファイルの文字列を grep で見ている。YAML として読めるかは確かめていない。
- PostToolUse の形式チェックも、同じく通ってしまった可能性がある（未確認）。

## 改善の候補

- description に「: 」を書かない、または値を引用符で囲むことを、`templates/メモ.md` の注意書きに足す。
- `/verify` か形式チェックに、YAML として読めるかの確認を足す（例：Obsidian CLI の eval で metadataCache の frontmatter が空のファイルを探す）。

## 再発であること

同じ問題は 2026-12-05 にも起きていた（[[description が @ で始まるか途中にコロンと空白を含むと YAML として読めなくなる]]）。そのときの対応案（引用符で囲む決まり、YAML として読めるかの確認）がまだ実施されていないため、2回目が起きた。`/rethink` では2件をまとめて扱う。

## 対応（2026-12-09、/rethink 案A）

- `.claude/hooks/check-yaml.sh` を追加し、`.claude/settings.json` の PostToolUse（Write|Edit）に登録した。知識ベースの範囲の .md を書くたびに点検し、危ない書き方があれば警告する（止めはしない）。
- `scripts/queries/yaml-risky.sh` で同じ点検をまとめて実行できる。中身は `scripts/queries/yaml-check.js`（パッケージ不要、node のみ）。
- `/verify` の YAML の確認で、このスクリプトを使うよう1行足した。
- `templates/` の4つの `_schema` に `yaml_rule`（値を引用符で囲む条件）を足した。
- 実施済み（2026-12-09）：CLAUDE.md 第4章の例を `description: "タイトルに無い…"` と引用符つきに直した（CLAUDE.md は deny で保護されているため、ユーザーが手作業で修正）。
