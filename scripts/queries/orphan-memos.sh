#!/bin/bash
# どの地図（地図/）にもリンクされていないメモを一覧する
cd "$(dirname "$0")/../.." || exit 1
for f in メモ/*.md; do
  [ -f "$f" ] || continue
  n=$(basename "$f" .md)
  grep -rqF "[[$n]]" 地図/ 2>/dev/null || echo "$f"
done
