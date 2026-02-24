# Extended Gotchas & Pitfalls

Common errors and their fixes, organized by diagram type.

## General

- **Special characters in labels:** Wrap labels with special characters in double quotes: `A["Label with (parens)"]`
- **Comments:** Use `%%` for single-line comments in mermaid (not `//` or `#`)
- **The word "end":** In flowcharts, `end` is a reserved keyword. Use `End` (capitalized) or wrap in quotes: `id["end"]`
- **First character after `---`:** Characters `o` and `x` at the start of an edge label can be parsed as arrow decorators. Workaround: add a space or use quotes
- **Empty diagrams:** A diagram with only the keyword and no content will fail to parse
- **Whitespace sensitivity:** Several diagram types (mindmap, kanban, treemap) use indentation for hierarchy — mixing tabs and spaces causes silent errors

## Flowchart / Graph

- `graph` is the v1 flowchart syntax; prefer `flowchart` for v2 features (subgraphs, improved styling)
- Node IDs starting with reserved words (`end`, `graph`, `subgraph`) cause parse errors
- Subgraph labels need `["quotes"]` if they contain spaces
- Arrow types: `-->`, `-.->`, `==>`, `--x`, `--o`, `<-->` — the `x`/`o` endings are special decorators

## Sequence Diagram

- `participant` declarations are optional but control ordering
- `actor` vs `participant`: different shapes
- Activation: `activate`/`deactivate` or `+`/`-` suffixes on arrows
- Notes: `Note right of A: text` — position is `right of`, `left of`, `over`

## State Diagram

- **Prefer `stateDiagram-v2`** over `stateDiagram` — v2 has better features (notes, styling, concurrency)
- `[*]` for start and end states
- Nested states use `state "Name" as id { ... }`
- `<<choice>>`, `<<fork>>`, `<<join>>` stereotypes available in v2

## Gantt

- Date format matters: default is `YYYY-MM-DD`. Use `dateFormat` to change
- `section` groups tasks visually but doesn't affect scheduling
- Task dependencies: `after taskId`
- `excludes weekends` and `excludes 2024-12-25` for non-working days
- Tasks must have unique IDs if referenced in dependencies

## ER Diagram

- Relationship syntax: `ENTITY1 ||--o{ ENTITY2 : "label"`
- Cardinality markers: `||` (exactly one), `o|` (zero or one), `}|` (one or more), `}o` (zero or more)
- Attribute syntax: `type name PK "comment"` — keys: `PK`, `FK`, `UK`

## Pie Chart

- Values are numeric; labels in quotes
- `showData` keyword after `pie` to display values in the chart

## Git Graph

- Commands: `commit`, `branch`, `checkout`, `merge`
- `commit id: "msg" tag: "v1.0" type: HIGHLIGHT`
- Branch names cannot contain spaces
- `mainBranchName` in config to rename `main`

## Mindmap

- **Indentation-only hierarchy** — do NOT use `-->` arrows
- Root node is the first line after `mindmap`
- Shapes: `(round)`, `[square]`, `((cloud))`, `))bang((`, `{hexagon}`
- `::icon(fa fa-book)` for icons after node text

## C4 Diagrams

- **Function-call syntax**, NOT graph edges — `Rel(from, to, "label")` not `from --> to`
- Parameters are positional by default; use `$` prefix for named params
- `Lay_U`/`Lay_D`/`Lay_L`/`Lay_R` layout hints are NOT supported in mermaid's C4
- Descriptions support `<br/>` for line breaks

## Radar

- **REQUIRES `radar-beta`** — plain `radar` will NOT parse (detector regex is `/^\s*radar-beta/`)
- Minimum 3 axes recommended for meaningful visualization
- Values can be positional or key-value pairs, but don't mix styles in one curve

## Architecture

- **REQUIRES `architecture-beta`** — the detector matches `/architecture/` but the parser grammar demands the literal `architecture-beta`
- Gated by `includeLargeFeatures` flag (enabled by default, absent in `@mermaid-js/tiny`)
- Icons use `(iconName)` syntax — built-in: cloud, database, disk, internet, server
- Nodes must be declared before use in edges
- Groups cannot be direct edge endpoints — use `{group}` modifier

## Treemap

- All node names MUST be quoted: `"Name"` or `"Name": value`
- Accepts both `treemap-beta` and `treemap`
- Hierarchy is indentation-based
- Very small values relative to siblings will be difficult to see

## Sankey

- **Exactly 3 CSV columns:** `source,target,value` — no more, no less
- No trailing commas
- No header row
- Accepts both `sankey-beta` and `sankey`

## Packet

- Bit ranges must not overlap
- `+N` bit count format only available in mermaid v11.7.0+
- Accepts both `packet-beta` and `packet`

## Kanban

- Indentation is significant — tasks must be indented under their column
- `@{ ... }` metadata syntax is strict — use exact key names
- Priority values are case-sensitive: `Very High`, `High`, `Low`, `Very Low`

## Block

- `end` keyword required to close nested `block:id` blocks
- `space` and `space:N` for positioning control
- Accepts both `block-beta` and `block`

## XY Chart

- Multi-word category names need quotes in the array: `["Q1 2024", "Q2 2024"]`
- Accepts both `xychart-beta` and `xychart`
- `xychart horizontal` for horizontal orientation (must be on the keyword line)

## Quadrant Chart

- **All point coordinates must be 0.0–1.0** — values outside this range cause errors
- Quadrant numbering: 1=top-right, 2=top-left, 3=bottom-left, 4=bottom-right

## ZenUML

- **External package** — requires `@mermaid-js/mermaid-zenuml`, not part of core mermaid
- **Completely different syntax** from native `sequenceDiagram`
- Uses programming-style constructs: `if/else`, `while`, `try/catch`
- Uses `{ }` for nesting, `//` for comments
