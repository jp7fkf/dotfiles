---
paths: ["**/*.sh", "**/*.bash", "**/.bashrc", "**/.zshrc"]
---
# Shell
- 先頭は `#!/usr/bin/env bash` と `set -euo pipefail`
- 変数展開は常にクォートする(`"$var"`、配列は `"${arr[@]}"`)
- 変更後は `shellcheck` を通し、指摘は無視せず原因を直す
- `rm` / `mv` / `chmod -R` を使うスクリプトは対象パスの検証を入れる
- 一時ファイルは `mktemp` + `trap ... EXIT` で後始末する
- bash 前提の機能(配列・`[[ ]]`)を使うなら sh ではなく bash と明記する
