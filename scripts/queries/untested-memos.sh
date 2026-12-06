#!/bin/bash
# 結果が「未検証」のまま残っているメモを、試した日つきで一覧する
cd "$(dirname "$0")/../.." || exit 1
grep -rl '^結果: 未検証' メモ/ 2>/dev/null | while read -r f; do
  d=$(grep -m1 '^試した日:' "$f" | sed 's/^試した日: *//')
  echo "${d:-日付なし}  $f"
done | sort
