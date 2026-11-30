#!/usr/bin/env bash
# PostToolUse(Edit|Write): 拡張子に応じて自動整形。ツール未導入なら黙ってスキップ
f=$(jq -r '.tool_input.file_path // ""')
[ -f "$f" ] || exit 0
case "$f" in
  *.go) command -v gofmt >/dev/null && gofmt -w "$f" ;;
  *.py) command -v ruff  >/dev/null && ruff format "$f" ;;
  *.sh|*.bash) command -v shfmt >/dev/null && shfmt -w "$f" ;;
esac
exit 0
