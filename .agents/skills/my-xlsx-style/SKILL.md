---
name: my-xlsx-style
description: >-
  Use for XLSX work to choose sheet layout, basic cell display formats,
  and the simplest formula for each cell
---
# XLSX style

## Layout and formatting

- Prefer 1 self-contained sheet without cross-sheet references
- For live presentations or personal use, keep sheets uncluttered
  - Unless user requests text notes, omit them
- Use only basic cell formats, e.g., `General` or trailing zeros to align decimals
- Keep display logic outside formulas, e.g., use accounting formats and colors

## Formulas

- For each cell, use the simplest formula that produces the intended result
- Do not convert data types in formulas
- Unless user requests them, omit unnecessary `IF` and `IFERROR` calls
