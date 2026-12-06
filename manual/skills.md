---
description: 使えるコマンドの一覧と、いつ使うか
type: manual
generated_from: "arscontexta-0.8.0"
---
# コマンド一覧

コマンド名は英語のままです。スキルは Claude Code の再起動後に使えます。

## 処理
- `/reduce [ファイル]` -- 資料からメモを取り出す。受信箱に資料があるとき。
- `/reflect` -- 新しいメモを既存メモ・地図につなぐ。メモを作った後。
- `/reweave` -- 古いメモを見直して新しい関連を足す。メモが増えたとき。
- `/verify` -- description・テーマ・リンクの品質確認。
- `/validate` -- スキーマ（必須項目）の検査。

## 一括・キュー
- `/seed [ファイル]` -- 資料をキューに載せる。
- `/ralph [N]` -- キューのタスクを N 件、順に処理する。
- `/pipeline [ファイル]` -- 資料1件を最後まで一気に処理する。
- `/tasks` -- タスクとキューの確認。

## 見る・調べる
- `/next` -- 次にやるとよいことを1つ提案。
- `/stats` -- メモ数やリンク数の統計。
- `/graph` -- 孤立メモやつながりの薄い所の分析。
- `/learn [テーマ]` -- ウェブで調べて受信箱に出典つきで置く。

## 振り返り・改善
- `/remember [内容]` -- 運用上の気づきを記録。
- `/rethink` -- 観察と矛盾の見直し。
- `/refactor` -- 設定変更に合わせた構造の再編計画。

プラグインのコマンド：`/arscontexta:health`、`/arscontexta:help`、`/arscontexta:ask`、`/arscontexta:architect`、`/arscontexta:tutorial`。

関連：[[workflows]]、[[meta-skills]]。 [[manual]] に戻る。
