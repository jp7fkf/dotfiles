---
name: kicad-review
description: KiCad プロジェクトの ERC/DRC 実行、レビュー、製造出力(Gerber/PDF/BOM)を kicad-cli で行う。回路図・基板の確認や出力を頼まれたときに使う
---
# KiCad レビュー / 出力

ファイルは直接編集せず、`kicad-cli` で検査・出力する。

```bash
kicad-cli sch erc  --output erc.rpt  <name>.kicad_sch
kicad-cli pcb drc  --output drc.rpt  <name>.kicad_pcb
kicad-cli sch export pdf --output <name>.pdf <name>.kicad_sch
kicad-cli pcb export gerbers --output fab/ <name>.kicad_pcb
```

手順:
1. ERC → DRC を実行し、エラー / 警告を件数と要点で報告する
2. エラーが残る場合は出力に進まず、原因と修正方針を提示する
3. 出力先ディレクトリが既存ファイルを上書きしないか確認する
4. サブコマンドのオプションは `kicad-cli <cmd> --help` で確認する(版により異なる)
