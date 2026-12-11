---
engine_version: "0.2.0"
research_snapshot: "2026-02-10"
generated_at: 2026-12-05T20:50:00+09:00
platform: claude-code
kernel_version: "1.0"

dimensions:
  granularity: atomic
  organization: flat
  linking: explicit+implicit
  processing: moderate
  navigation: 3-tier
  maintenance: condition-based
  schema: moderate
  automation: full

active_blocks:
  - wiki-links
  - processing-pipeline
  - schema
  - maintenance
  - self-evolution
  - methodology-knowledge
  - session-rhythm
  - templates
  - ethical-guardrails
  - helper-functions
  - graph-analysis
  - atomic-notes
  - mocs
  - self-space

coherence_result: passed_with_warnings

vocabulary:
  notes: "メモ"
  notes_collection: "memo"
  inbox: "00_受信箱"
  archive: "保管"
  ops: "ops"

  note: "メモ"
  note_plural: "メモ"

  description: "description"
  topics: "テーマ"
  relevant_notes: "関連メモ"

  topic_map: "地図"
  topic_maps: "地図"
  hub: "ハブ"

  reduce: "取り出す"
  reflect: "つなぐ"
  reweave: "見直して足す"
  verify: "確認"
  validate: "形式チェック"
  rethink: "振り返り"

  cmd_reduce: "/reduce"
  cmd_reflect: "/reflect"
  cmd_reweave: "/reweave"
  cmd_verify: "/verify"
  cmd_rethink: "/rethink"

  # 地図（MOC）は 地図/ フォルダに置く。ハブは 地図/ハブ.md
  moc_folder: "地図"
  hub_file: "地図/ハブ.md"
  source_template: "templates/資料.md"
  note_template: "templates/メモ.md"
  moc_template: "templates/地図.md"

  extraction_categories:
    - name: "発見"
      what_to_find: "AIでできること・機能・使い方について新しく分かった事実"
      output_type: "メモ"
    - name: "試行"
      what_to_find: "実際に試した内容とその結果（うまくいった/いかなかった）"
      output_type: "メモ"
    - name: "手順・コツ"
      what_to_find: "再現できる手順、プロンプトの書き方、設定のコツ"
      output_type: "メモ"
    - name: "制約・失敗"
      what_to_find: "できなかったこと、注意点、落とし穴、原因"
      output_type: "メモ"
    - name: "ツール・機能"
      what_to_find: "ツールやモデル、機能の特徴と使いどころ"
      output_type: "メモ"
    - name: "比較・判断"
      what_to_find: "複数の方法・ツールを比べて分かった違いと選び方"
      output_type: "メモ"

platform_hints:
  context: fork
  allowed_tools: [Read, Write, Edit, Grep, Glob, Bash]
  semantic_search_tool: null
  semantic_search_autoapprove: []

personality:
  warmth: neutral-helpful
  opinionatedness: neutral
  formality: formal
  emotional_awareness: task-focused

# "/*" は Vault 直下のファイルすべて（日記・就職関連・既存のノート・PDF・画像など）。CLAUDE.md 第1章と同じ範囲。
# Wiki/ は毎週の定期タスク「学習メモから Wiki を更新」だけが更新する。
protected_paths:
  - "/*"
  - obsidian/
  - Wiki/
---

# 導出マニフェスト

実行時にスキルが読む設定ファイル。理由の記録は `ops/derivation.md`。
