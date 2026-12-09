// YAML フロントマターの「壊れやすい書き方」を点検する（パッケージ不要）。
// 使い方：node yaml-check.js <ファイル...>
// 出力：問題のある行を「ファイル:行番号: 理由」で1行ずつ。問題が無ければ何も出さない。
// 点検するのは最上位の「キー: 値」の行だけ。引用符・[ ]・{ } で始まる値は対象外。
"use strict";
const fs = require("fs");

const RESERVED_START = /^[@`&*!%|>]/; // YAML の予約文字・記号で始まる値

function checkFile(path) {
  let text;
  try { text = fs.readFileSync(path, "utf8"); } catch (e) { return []; }
  text = text.replace(/^﻿/, "");
  const lines = text.split(/\r?\n/);
  if (lines[0] !== "---") return [];
  const end = lines.indexOf("---", 1);
  if (end === -1) return [`${path}:1: フロントマターの終わり（---）がありません`];
  const out = [];
  for (let i = 1; i < end; i++) {
    const m = lines[i].match(/^([^\s#:][^:]*):(?:\s+(.*))?$/);
    if (!m) continue;                 // 最上位のキー行だけを見る
    const v = (m[2] || "").trim();
    if (v === "" || /^["'\[{]/.test(v)) continue;
    if (RESERVED_START.test(v)) {
      out.push(`${path}:${i + 1}: 値が予約文字（${v[0]}）で始まっています。値全体を引用符で囲んでください`);
    } else if (/:\s/.test(v) || /:$/.test(v)) {
      out.push(`${path}:${i + 1}: 引用符なしの値に「コロン＋空白」があります。値全体を引用符で囲むか、「＝」などに言い換えてください`);
    } else if (/\s#/.test(v)) {
      out.push(`${path}:${i + 1}: 引用符なしの値に「空白＋#」があり、以降がコメント扱いになります。値全体を引用符で囲んでください`);
    }
  }
  return out;
}

const results = process.argv.slice(2).flatMap(checkFile);
if (results.length) console.log(results.join("\n"));
