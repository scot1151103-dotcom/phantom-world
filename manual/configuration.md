---
description: ops/config.yaml での設定調整と、各設定の意味
type: manual
generated_from: "arscontexta-0.8.0"
---
# 設定

設定は `ops/config.yaml` を編集して変えます。理由の記録は `ops/derivation.md`。

## 主な項目
- `processing.depth`：`deep`（丁寧）/ `standard`（既定）/ `quick`（急ぎ）
- `processing.chaining`：`manual` / `suggested`（既定）/ `automatic`
- `processing.extraction.selectivity`：`strict` / `moderate`（既定）/ `permissive`
- `git`：無効のまま（この Vault では git を使いません）
- `protected_paths`：自動処理の対象外。既存ノートの保護に使います
- `features.semantic-search`：意味検索。qmd を導入したときだけ true に

## この構成の意味
粒度は atomic（1発見・1試行につき1メモ）、構成は flat、ナビゲーションは 3階層（ハブ → 地図 → メモ）、スキーマは moderate、自動化は full（git を除く）。

大きな変更は `/arscontexta:architect` で相談してから行うと安全です。

関連：[[meta-skills]]、[[troubleshooting]]。 [[manual]] に戻る。
