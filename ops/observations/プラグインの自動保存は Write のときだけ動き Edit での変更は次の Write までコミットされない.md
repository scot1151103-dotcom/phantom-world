---
description: Ars Contexta の auto-commit.sh は PostToolUse の matcher が Write だけなので、既存ファイルを Edit で直してもその場ではコミットされない。変更は次に Write が動いたときに git add -A でまとめて記録される。
category: surprise
status: implemented
implemented_in: .claude/skills/*/SKILL.md
observed: 2026-12-06
---

# プラグインの自動保存は Write のときだけ動き Edit での変更は次の Write までコミットされない

## 何が起きたか

2026-12-06 に git 管理と自動保存を有効にした（`.arscontexta` の `git: true`、`ops/config.yaml` の `auto_commit: true`）。その直後に `ops/methodology/derivation-rationale.md` を Edit で直したが、`git log` に新しいコミットは増えなかった。

プラグインの `hooks/hooks.json` を見ると、auto-commit.sh は `"matcher": "Write"` の PostToolUse hook（非同期）として登録されていた。Edit は対象外。

## どう困ったか

メモや地図の更新はほとんど Edit で行うので、「書き込みのたびに自動で記録する」という CLAUDE.md の説明と実際の動きがずれる。Edit の変更が消えるわけではなく、次の Write でまとめてコミットされる。

## 何を変えるとよさそうか

- Vault 側の `.claude/settings.json` に、Edit でも auto-commit を動かす PostToolUse hook を足す（プラグインの script を Vault の .claude/hooks/ に複製して呼ぶ）。
- または、CLAUDE.md の説明を「新しいファイルを書き込んだときに、それまでの変更をまとめて記録する」に合わせる。

## 対応（2026-12-09、/rethink 案G）

16スキルの git の説明に「自動コミットは Write のときだけ動くので、Edit や Bash だけで変更したときは作業の最後に git add と git commit する」と書いた。プラグインの matcher 自体は変えていない。

## 対応（2026-12-11）

CLAUDE.md 第0章と ops/config.yaml のコメントの「書き込みのたびに自動で記録」を、実際の動き（Write のときだけ動く。Edit や Bash だけの変更は最後に手動でコミット）に合わせて書き直した。これで CLAUDE.md・config.yaml・スキルの説明が揃った。
