#!/bin/bash
# メモ/ 内のファイルを書いたとき、必須項目が揃っているか確認する（警告のみ。git は使わない）
INPUT=$(cat)
FILE=$(printf '%s' "$INPUT" | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{console.log((JSON.parse(s).tool_input||{}).file_path||"")}catch(e){console.log("")}})' 2>/dev/null)
[ -z "$FILE" ] && exit 0
FILE=$(printf '%s' "$FILE" | tr '\' '/')
case "$FILE" in
  */メモ/*.md) ;;
  *) exit 0 ;;
esac
[ -f "$FILE" ] || exit 0
HEAD=$(head -30 "$FILE")
W=""
printf '%s\n' "$HEAD" | head -1 | grep -q '^---' || W="${W}YAMLフロントマターがありません。"
printf '%s\n' "$HEAD" | grep -q '^description:' || W="${W}description がありません。"
printf '%s\n' "$HEAD" | grep -q '^topics:' || W="${W}topics（テーマ）がありません。"
printf '%s\n' "$HEAD" | grep -q '^試した日:' || W="${W}試した日 がありません。"
printf '%s\n' "$HEAD" | grep -q '^結果:' || W="${W}結果 がありません。"
if [ -n "$W" ]; then
  NAME=$(basename "$FILE" .md)
  echo "{\"additionalContext\": \"スキーマ警告 ($NAME): ${W}\"}"
fi
exit 0
