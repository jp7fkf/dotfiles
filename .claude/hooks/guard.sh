#!/usr/bin/env bash
# PreToolUse(Bash): 危険なコマンドを exit 2 でブロックする
cmd=$(jq -r '.tool_input.command // ""')
if echo "$cmd" | grep -Eq 'rm +-[a-zA-Z]*r[a-zA-Z]*f|git +push .*(--force|-f( |$))|git +reset +--hard|curl .*\| *(ba)?sh|wget .*\| *(ba)?sh'; then
  echo "guard.sh: blocked: $cmd" >&2
  exit 2
fi
exit 0
