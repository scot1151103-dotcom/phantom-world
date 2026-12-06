#!/bin/bash
# 結果が「いかなかった」のメモを一覧する
cd "$(dirname "$0")/../.." || exit 1
rg -l '^結果: いかなかった' メモ/ 2>/dev/null || grep -rl '^結果: いかなかった' メモ/ 2>/dev/null
