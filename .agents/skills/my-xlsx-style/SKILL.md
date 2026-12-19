---
name: my-xlsx-style
description: >-
  When working with XLSX files, use simple formulas, basic formatting,
  and uncluttered sheets
---
# XLSX Style

- Prefer 1 self-contained sheet without cross-sheet references
- Keep sheets uncluttered for personal use or live presentations
  - Unless user requests text notes, omit them
- Use only basic cell formatting, e.g., `General` number format or trailing zeros
  to align decimal places

## Formulas

- Use simplest formula for each cell
- Keep display logic out of formulas, e.g., accounting formats and colors
- Do not convert data types in formulas
- Unless user requests them, omit unnecessary `IF` and `IFERROR` calls
