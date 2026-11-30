---
paths: ["**/*.py", "**/pyproject.toml", "**/requirements*.txt"]
---
# Python
- 整形・lint は `ruff format` / `ruff check` を使う(プロジェクト設定があればそれに従う)
- 公開関数には型ヒントを付ける
- 仮想環境(venv / uv)内で実行し、システムの Python に `pip install` しない
- 例外は具体的な型で捕捉し、`except Exception: pass` は書かない
- パスは `pathlib.Path`、外部コマンドは `subprocess.run([...], check=True)`(`shell=True` は避ける)
- テストは pytest。新規ロジックには最低1つテストを付ける
