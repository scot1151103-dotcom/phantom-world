---
description: この知識ベースがどう導出されたかの記録（architect / reseed が参照する）
created: 2026-12-05
engine_version: "1.0.0"
---

# 導出記録

## 構成の次元
| 次元 | 位置 | 会話からの根拠 | 確度 |
|------|------|----------------|------|
| 粒度 (Granularity) | atomic（1発見・1試行につき1メモ） | 「1件1メモで積み上げる」 | High |
| 構成 (Organization) | flat（メモ/ は平置き。分類は地図とtagsで） | 既存 Vault の tags 運用に合わせる | Medium |
| リンク (Linking) | explicit + implicit（意味検索は未導入のため explicit が中心） | 試行同士のつながりを残したい | Medium |
| 処理 (Processing) | moderate（処理の深さ processing.depth は standard。Personal Assistant を土台に Research を少し足す） | 調べた内容を整理して積む | High |
| ナビゲーション | 3-tier（ハブ → 地図 → メモ） | 既定 | Inferred |
| 保守 (Maintenance) | condition-based | 既定 | Inferred |
| スキーマ (Schema) | moderate（description, テーマ, 試した日, 結果, 関連メモ, tags） | 指定された項目 | High |
| 自動化 (Automation) | full（git 自動保存あり。2026-12-06 変更） | 当初は「git 関連は行わない」。2026-12-06 にユーザーの依頼で git 管理と自動保存を有効化 | High |

## 口調（Personality）
| 次元 | 位置 | 根拠 |
|------|------|------|
| Warmth | neutral-helpful | 丁寧・素直・中立の指定 |
| Opinionatedness | neutral | 既定 |
| Formality | 丁寧（です・ます調） | 指定 |
| Emotional Awareness | task-focused | 既定 |

personality.enabled: false（中立・丁寧の既定のまま）

## 語彙の対応
| 汎用語 | この Vault での語 | 区分 |
|--------|------------------|------|
| notes | メモ/ | フォルダ |
| inbox | 00_受信箱/ | フォルダ |
| archive | 保管/ | フォルダ |
| MOC | 地図（地図/ に置く） | ナビゲーション |
| note | メモ | ノート種別 |
| reduce | /reduce（調べた資料からメモを取り出す） | 処理 |
| reflect | /reflect（関連メモ・地図につなぐ） | 処理 |
| reweave | /reweave（古いメモに新しい関連を足す） | 処理 |
| verify | /verify（品質確認） | 処理 |
| description | description（1文の要約） | フィールド |
| topics | テーマ（YAMLキーは topics のまま） | フィールド |
| relevant_notes | 関連メモ | フィールド |

コマンド名（/reduce など）は、ユーザーがすでにこの名前で呼んでいるため英語のまま。

## プラットフォーム
- Tier: Claude Code（Claudian 経由・Vault 直下で動作）
- 自動化: full（git 管理・自動保存あり。push はユーザーの依頼時のみ）

## 有効な機能ブロック
- [x] wiki-links（必須）
- [x] processing-pipeline（必須）
- [x] schema（必須）
- [x] maintenance（必須）
- [x] self-evolution（必須）
- [x] methodology-knowledge（必須）
- [x] session-rhythm（必須）
- [x] templates（必須）
- [x] ethical-guardrails（必須）
- [x] helper-functions（必須）
- [x] graph-analysis（必須）
- [x] atomic-notes（粒度が atomic のため）
- [x] mocs（3-tier ナビゲーションのため）
- [x] self-space（self/ を使う）
- [ ] semantic-search（qmd を入れない方針のため除外。後から追加可能）
- [ ] personality（既定の中立口調のため除外）
- [ ] multi-domain（単一領域のため除外）

## 整合性検証
- ハード制約: 3件確認、違反なし（atomic + 3-tier のため navigational vertigo なし）
- ソフト制約: atomic + standard 処理は許容範囲。implicit linking は意味検索なしのため explicit を優先して補う（調整済み）
- 補償メカニズム: 意味検索の代わりに、地図と tags、/reflect による明示的リンクで補う

## 失敗モードのリスク
1. 収集だけして処理しない（受信箱の滞留）
2. 孤立メモ（どの地図にも属さない）
3. description が貧弱で後から見つからない
4. 既存ノートへの誤った自動処理（この Vault 固有のリスク。CLAUDE.md で対象外を明記）

## 生成パラメータ
- フォルダ: 00_受信箱 / メモ / 地図 / 保管 / self / templates / ops / manual
- スキル: 16 本（skill-sources から複製。説明文を日本語化）
- フック: session-orient.sh（構造確認）、validate-note.sh（スキーマ確認）。git 自動保存はプラグインの auto-commit.sh（Write 時のみ動作）
- テンプレート: メモ、地図、資料（取り込み用）、観察
- トポロジー: skills（fork コンテキスト）
- 省略: qmd / MCP 設定（git init と auto-commit は 2026-12-06 に追加）
