---
description: 初期設定の各項目を選んだ理由（会話で得た根拠つき）
category: derivation-rationale
created: 2026-12-05
status: active
---
# AI活用の知識ベースの導出理由

用途は、AIで何ができるか・どう使うかを調べたり試したりした内容を1件1メモで積み上げること。このため粒度は atomic（1発見・1試行につき1メモ）、処理深度は standard とした。Personal Assistant プリセットを土台にしつつ、資料から発見を取り出す Research の要素を少し足している。

メモの項目は description、テーマ（topics）、試した日、結果、関連メモ、tags。tags は既存 Vault と同じリスト形式の tags プロパティを使う。

Claudian は Vault 直下で動くため、構造は Vault 直下に置いた（00_受信箱/、メモ/、地図/、保管/、self/、templates/、ops/、manual/）。既存ノート（日記、就職関連、PDF、obsidian/ フォルダ）は移動・編集・取り込みをせず、自動処理の対象外とした。

自動化は full。当初は git の自動保存と git init を行わなかったが、2026-12-06 にユーザーの依頼で git 管理と自動保存を有効にした（.arscontexta の git: true、ops/config.yaml でも有効）。日記・就職関連・PDF と、APIキー入りのプラグイン設定・Claudian の会話履歴は .gitignore で除外している。GitHub への push はユーザーの依頼時のみ。qmd などの外部ツールと MCP 設定は導入しておらず、意味検索は無効。その分、地図・tags・/reflect による明示的リンクで補う。口調は丁寧・素直・中立で、personality は無効（既定）。

---

テーマ:
- [[methodology]]
