---
name: my-xlsx-style
description: >-
  Use for XLSX work to choose sheet layout, basic cell formatting, and
  simple formulas
---
# Keep XLSX files simple

## Choose layout and display formats

- Prefer 1 self-contained sheet with no cross-sheet references
- For live presentations or personal use, keep sheets free of clutter
  - Unless user requests them, omit text notes
- Limit cell formatting to basics, e.g., `General` number format or trailing
  zeros for decimal alignment

## Simplify each cell's formula

- Use simplest formula for each cell
- Handle display logic outside formulas, e.g., accounting formats and colors
- Do not convert data types in formulas
- Unless user requests them, omit unnecessary calls to `IF` and `IFERROR`
