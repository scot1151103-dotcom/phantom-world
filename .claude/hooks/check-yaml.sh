#!/bin/bash
# 知識ベースの範囲の .md を書いたとき、YAML が壊れやすい書き方をしていないか点検する（警告のみ。止めない）
# 点検の中身は scripts/queries/yaml-check.js（scripts/queries/yaml-risky.sh と共通）
INPUT=$(cat)
FILE=$(printf '%s' "$INPUT" | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{console.log((JSON.parse(s).tool_input||{}).file_path||"")}catch(e){console.log("")}})' 2>/dev/null)
[ -z "$FILE" ] && exit 0
FILE=$(printf '%s' "$FILE" | tr '\\' '/')
case "$FILE" in
  */00_受信箱/*.md|*/メモ/*.md|*/地図/*.md|*/保管/*.md|*/self/*.md|*/templates/*.md|*/ops/*.md|*/manual/*.md) ;;
  *) exit 0 ;;
esac
[ -f "$FILE" ] || exit 0
MSG=$(node scripts/queries/yaml-check.js "$FILE" 2>/dev/null)
[ -z "$MSG" ] && exit 0
printf '%s' "YAML 警告（このままだと Obsidian が項目を全部読み飛ばします）:
$MSG" | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{console.log(JSON.stringify({hookSpecificOutput:{hookEventName:"PostToolUse",additionalContext:s}}))})'
exit 0
