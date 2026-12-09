#!/bin/bash
# 知識ベースの範囲の .md を、YAML が壊れやすい書き方（引用符なしの値に「: 」や「 #」、予約文字で始まる値）で点検する
# 何も出なければ問題なし。Vault 直下の既存ノートや obsidian/ は対象外（CLAUDE.md 第1章）
cd "$(dirname "$0")/../.." || exit 1
find 00_受信箱 メモ 地図 保管 self templates ops manual -name '*.md' -print0 2>/dev/null \
  | xargs -0 node scripts/queries/yaml-check.js
