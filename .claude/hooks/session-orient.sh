#!/bin/bash
# セッション開始時に、知識ベースの構造と状態を表示する（読み取りのみ）
count() { [ -d "$1" ] && find "$1" -maxdepth 1 -name '*.md' 2>/dev/null | wc -l | tr -d ' ' || echo 0; }
echo "== AI活用の知識ベース: 構造確認 =="
echo "メモ: $(count メモ) 件 / 地図: $(count 地図) 件 / 00_受信箱: $(count 00_受信箱) 件"
echo "観察(未処理の目安): $(count ops/observations) 件 / 矛盾: $(count ops/tensions) 件"
INBOX=$(count 00_受信箱)
[ "$INBOX" -ge 5 ] && echo "注意: 00_受信箱 に ${INBOX} 件あります。/reduce か /pipeline で処理を検討してください。"
echo "最初に self/identity.md, self/methodology.md, self/goals.md を読んでください。"
echo "Vault 直下の既存ノート（日記・就職関連・PDF・obsidian/）は自動処理の対象外です。"
if [ -f ops/reminders.md ]; then
  DUE=$(grep -E '^- \[ \] [0-9]{4}-[0-9]{2}-[0-9]{2}' ops/reminders.md | head -5)
  [ -n "$DUE" ] && { echo "リマインダー:"; echo "$DUE"; }
fi
exit 0
