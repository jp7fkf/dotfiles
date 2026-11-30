---
name: github-workflow
description: gh / git で issue 確認・ブランチ作成・コミット・PR 作成を行う手順。GitHub 上の作業や PR 準備を頼まれたときに使う
---
# GitHub ワークフロー

1. `gh issue view <n>` で要件を確認する
2. `git status` / `git diff` で現状を把握する
3. 作業ブランチを切る(`feature/<短い説明>`)。main では作業しない
4. 変更をコミット(小さく、1コミット1目的)
5. PR 作成前に差分を再確認し、秘密情報や生成物の混入がないか見る
6. `gh pr create` の本文は「目的 / 変更点 / 確認方法」で書く
7. push と merge は権限設定に従う。deny されている場合は実行せず、コマンドを提示して人に任せる
