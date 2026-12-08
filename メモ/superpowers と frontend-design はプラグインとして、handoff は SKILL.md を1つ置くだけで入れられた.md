---
description: 公式マーケットにあるものは claude plugin install の1行で入り、大きなセットの中の1つだけ欲しいスキルは SKILL.md を個人用スキルのフォルダにコピーすれば済んだ。入れた後の claude plugin details で、毎回の負担（superpowers は約850トークン）が分かる。
topics: ["[[Claude Code のスキル]]", "[[AI活用の試行]]"]
試した日: 2026-12-08
結果: うまくいった
関連メモ: ["[[スキルは入れすぎると呼び分けが崩れるので、作者と中身を確かめ、小さく試してから入れる]]", "[[frontend-design を使うと、青紫の配色などAIっぽい見た目を避けた Web ページを作れる]]", "[[スキルは仕事の手順書、MCP は外部ツールへの差し込み口、プラグインはそれらを束ねた箱で、3つは別物]]"]
tags: [Claude, ClaudeCode, スキル, プラグイン]
出典: https://github.com/obra/superpowers
---

# superpowers と frontend-design はプラグインとして、handoff は SKILL.md を1つ置くだけで入れられた

2026-12-08 に、次の3つを入れた。どれもユーザー単位（全プロジェクト共通）で、使えるようになるのは Claudian を再起動した後。

| 名前 | 作者・入手先 | 入れ方 | 中身 | 入れた理由 |
|------|-------------|--------|------|-----------|
| superpowers 7.0.2 | obra/superpowers（公式マーケット claude-plugins-official に掲載） | `claude plugin install superpowers@claude-plugins-official` | スキル15個と、セッション開始時に動くフック1つ | 作る前に質問で詰める（brainstorming）、手順を書き出す（writing-plans）、原因を順に潰す（systematic-debugging） |
| frontend-design 1.1.1 | Anthropic（anthropics/skills、公式マーケット） | `claude plugin install frontend-design@claude-plugins-official` | スキル1個 | 画面や Web ページを「AI っぽくない」見た目にする |
| handoff | mattpocock/skills | GitHub の `skills/productivity/handoff/SKILL.md` を `C:\Users\scot1\.claude\skills\handoff\SKILL.md` にそのまま保存 | スキル1個 | セッションの終わりに、次のセッションへの引き継ぎメモを作る |

## 入れる前に確かめたこと
- **superpowers**：スキル15個のセット。さらに、毎回のセッション開始時（起動・clear・compact）に「superpowers のスキルを使うように」という指示を読み込ませるフックが付いていた。「プラグインごと入れる（更新が楽）」と「3つだけコピーする（フックなし）」を比べ、ユーザーが前者を選んだ。
- **handoff**：プラグインで入れると、Matt Pocock さんのスキル27個がまとめて入る。その中の grill-me は、すでに入っているものと重なる。そこで handoff だけを取り出した。`disable-model-invocation: true` なので、`/handoff` と打ったときだけ動く。メモは Vault ではなく、Windows の一時フォルダ（`%TEMP%`）に保存される。
- `claude plugin details` は、入れた後でないと使えなかった（入れる前は「not found」になる）。

## 入れた後に分かったこと
`claude plugin details superpowers@claude-plugins-official` で、負担の見積もりが出る。
- 常に読み込まれる分：約850トークン／セッション（スキルの説明文と、フックが読み込ませる指示）。
- スキル本体は、使ったときだけ読み込まれる。brainstorming は約5.4k、writing-plans は約3.7k、systematic-debugging は約3.4k トークン。

## 気をつけること
- superpowers は開発向けの進め方を勧めることがある（作業用の別ブランチ、テストを先に書く、など）。この Vault のルールと合わない動きをしたら、Esc で止める。
- 外し方：
  - superpowers・frontend-design：`claude plugin uninstall <名前>@claude-plugins-official`
  - handoff：`C:\Users\scot1\.claude\skills\handoff` のフォルダを消す

## まだ確かめていないこと
- 再起動後、それぞれが実際に呼ばれるか。使ってよかったか、合わなかったか。
- superpowers のセッション開始時の指示が、この Vault の CLAUDE.md の進め方とぶつからないか。

---

資料: [[2026-12-08-claude-code-公式推奨スキル13選]]

関連メモ:
- [[スキルは入れすぎると呼び分けが崩れるので、作者と中身を確かめ、小さく試してから入れる]] -- 入れる前に作者と中身を確かめた実例
- [[frontend-design を使うと、青紫の配色などAIっぽい見た目を避けた Web ページを作れる]] -- 入れた frontend-design の中身
- [[スキルは仕事の手順書、MCP は外部ツールへの差し込み口、プラグインはそれらを束ねた箱で、3つは別物]] -- プラグイン（箱ごと）とスキル単体の違いが、そのまま入れ方の違いになった

テーマ:
- [[Claude Code のスキル]]
- [[AI活用の試行]]
