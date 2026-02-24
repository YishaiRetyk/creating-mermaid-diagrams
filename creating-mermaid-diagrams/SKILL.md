---
name: creating-mermaid-diagrams
description: Creates mermaid diagram files (.mmd) and renders them to SVG using mermaid-cli. Use when the user asks to create, render, or visualize diagrams, flowcharts, sequence diagrams, architecture diagrams, charts, or any diagramming task.
---

# Creating Mermaid Diagrams

## Workflow Overview

1. **Choose diagram type** from the keyword table below
2. **Write the `.mmd` file** with correct keyword and syntax
3. **Render to SVG** using the render script
4. **Check for errors** — if render fails, read stderr, fix syntax, re-render
5. **Deliver the SVG path** to the user

### Quick Checklist

- [ ] Correct keyword on first line (check `-beta`/`-v2` requirements below)
- [ ] No leading whitespace before the keyword (detectors use `^\s*keyword`)
- [ ] If using frontmatter, it must be the very first thing in the file
- [ ] Labels with special characters are quoted
- [ ] File saved with `.mmd` extension
- [ ] Render script produces valid SVG

---

## Rendering Commands

All rendering uses `@mermaid-js/mermaid-cli` via npx. The first run will download the package (~200MB due to Puppeteer/Chromium) — this is expected and only happens once.

### Render a single diagram

```bash
~/.claude/skills/creating-mermaid-diagrams/scripts/render.sh input.mmd output.svg
```

With options:

```bash
~/.claude/skills/creating-mermaid-diagrams/scripts/render.sh input.mmd output.svg \
  --theme dark --background transparent
```

With a JSON config file:

```bash
~/.claude/skills/creating-mermaid-diagrams/scripts/render.sh input.mmd output.svg \
  --config config.json
```

### Validate syntax without rendering

```bash
~/.claude/skills/creating-mermaid-diagrams/scripts/validate.sh input.mmd
```

### Batch render all .mmd files in a directory

```bash
~/.claude/skills/creating-mermaid-diagrams/scripts/batch-render.sh ./diagrams/ ./output/ --theme forest
```

### Environment variables

- `MMDC_VERSION` — pin mermaid-cli version (default: `11.12.0`, matching mermaid 11.12.2)

---

## Diagram Types — Keyword Table

**IMPORTANT:** Use the exact keyword shown. Some types REQUIRE a `-beta` or `-v2` suffix.

| Type | Keyword | Suffix Status | Notes |
|------|---------|---------------|-------|
| Flowchart | `flowchart TD` | — | Directions: TB, TD, BT, RL, LR |
| Graph (v1) | `graph TD` | — | Legacy; prefer `flowchart` |
| Sequence | `sequenceDiagram` | — | |
| Class | `classDiagram` | — | |
| State (v2) | `stateDiagram-v2` | Use `-v2` | Recommended over v1 |
| State (v1) | `stateDiagram` | — | Limited features |
| ER | `erDiagram` | — | |
| Gantt | `gantt` | — | |
| Pie | `pie` | — | |
| Git Graph | `gitGraph` | — | |
| User Journey | `journey` | — | |
| Mindmap | `mindmap` | — | `includeLargeFeatures` gated |
| Timeline | `timeline` | — | |
| Requirement | `requirementDiagram` | — | |
| Quadrant | `quadrantChart` | — | |
| C4 Context | `C4Context` | — | Function-call syntax |
| C4 Container | `C4Container` | — | |
| C4 Component | `C4Component` | — | |
| C4 Dynamic | `C4Dynamic` | — | |
| C4 Deployment | `C4Deployment` | — | |
| Kanban | `kanban` | — | |
| Sankey | `sankey-beta` | Optional | Both `sankey` and `sankey-beta` work |
| Packet | `packet-beta` | Optional | Both `packet` and `packet-beta` work |
| XY Chart | `xychart-beta` | Optional | Both `xychart` and `xychart-beta` work |
| Block | `block-beta` | Optional | Both `block` and `block-beta` work |
| Treemap | `treemap-beta` | Optional | Both `treemap` and `treemap-beta` work |
| **Architecture** | **`architecture-beta`** | **REQUIRED** | Parser grammar demands `-beta`. `includeLargeFeatures` gated. |
| **Radar** | **`radar-beta`** | **REQUIRED** | Detector only matches `radar-beta` |
| ZenUML | `zenuml` | — | **External package** `@mermaid-js/mermaid-zenuml` required |

**Note:** `mindmap`, `architecture`, and `flowchartElk` are gated behind `includeLargeFeatures` (enabled by default in standard builds, absent in `@mermaid-js/tiny`).

---

## Configuration via Frontmatter

Add YAML frontmatter to any `.mmd` file:

```
---
config:
  theme: forest
  look: handDrawn
  layout: elk
  themeVariables:
    primaryColor: "#4C566A"
---
flowchart TD
    A --> B
```

**Themes:** `default`, `base`, `dark`, `forest`, `neutral`
**Looks:** `classic` (default), `handDrawn`
**Layouts:** `dagre` (default), `elk`

Use `base` theme + `themeVariables` for full color control.

See [references/config-and-theming.md](references/config-and-theming.md) for full details on theme variables, per-diagram config keys, and mmdc CLI options.

---

## Top Gotchas

1. **`radar-beta` is REQUIRED** — plain `radar` will NOT parse
2. **`architecture-beta` is REQUIRED** — detector matches `/architecture/` but parser demands the literal `architecture-beta`
3. **`end` is reserved in flowcharts** — use `End`, `["end"]`, or `id_end` as node ID
4. **`o`/`x` after `---`** — these characters parse as arrow decorators; quote or space-pad the label
5. **Indentation diagrams** (mindmap, kanban, treemap) — mixing tabs and spaces causes silent failures
6. **Quadrant values must be 0.0–1.0** — anything outside this range causes errors
7. **Sankey needs exactly 3 CSV columns** — no header row, no trailing commas
8. **C4 uses function-call syntax** — `Rel(a, b, "label")` not `a --> b`
9. **ZenUML is external** — requires `@mermaid-js/mermaid-zenuml`, different syntax from `sequenceDiagram`
10. **No leading whitespace before keyword** — detectors match `^\s*keyword` but frontmatter must come before everything

See [references/gotchas.md](references/gotchas.md) for the complete list of pitfalls by diagram type.

---

## Design Guidance

### Choosing a diagram type

- **Process/flow:** `flowchart` (general), `sequenceDiagram` (time-ordered interactions)
- **Structure:** `classDiagram`, `erDiagram`, `architecture-beta`
- **Planning:** `gantt` (timeline), `kanban` (board), `timeline` (milestones)
- **Data/charts:** `pie`, `xychart-beta`, `sankey-beta`, `quadrantChart`, `radar-beta`
- **Hierarchy:** `mindmap`, `treemap-beta`
- **State/logic:** `stateDiagram-v2`, `block-beta`
- **Network:** `packet-beta`
- **Version control:** `gitGraph`
- **Requirements:** `requirementDiagram`
- **User stories:** `journey`

### Defaults

- Use `transparent` background (default in render script) for easy embedding
- Use `neutral` theme for documents that may be printed
- Use `dark` theme if the user's context is dark-mode
- Name files descriptively: `user-auth-flow.mmd`, `db-schema.mmd`

---

## Feedback Loop

When a render fails:

1. **Read the error output** — mmdc prints parse errors to stderr
2. **Common fixes:**
   - Wrong keyword or missing `-beta` suffix → check the keyword table
   - Syntax error on line N → check that line for typos, missing quotes, bad indentation
   - "No diagram type detected" → keyword has leading whitespace or typo
3. **Validate first:** Use `validate.sh` to check syntax before full render
4. **Re-render** after fixing

If stuck on a syntax issue, consult:
- [references/newer-diagrams.md](references/newer-diagrams.md) for newer diagram syntax
- [references/gotchas.md](references/gotchas.md) for known pitfalls

---

## Script Reference

All scripts are in `~/.claude/skills/creating-mermaid-diagrams/scripts/`.

### render.sh

Renders a single `.mmd` file to SVG.

```
Usage: render.sh <input.mmd> <output.svg> [OPTIONS]

Options:
  --theme THEME        Theme name (default, dark, forest, neutral, base)
  --background COLOR   Background color (default: transparent)
  --config FILE        Path to JSON config file

Exit codes: 0=success, 1=input error, 2=render error
```

### validate.sh

Checks mermaid syntax without producing output.

```
Usage: validate.sh <input.mmd>

Exit codes: 0=valid, 1=input error, 2=syntax error
```

### batch-render.sh

Renders all `.mmd` files in a directory.

```
Usage: batch-render.sh <input-dir> <output-dir> [OPTIONS]

Options:
  --theme THEME   Theme name

Reports summary of successes and failures.
Exit codes: 0=all succeeded, 1=any failed
```

---

## Reference Files

- [references/newer-diagrams.md](references/newer-diagrams.md) — Detailed syntax for architecture, radar, treemap, kanban, sankey, packet, block, xychart, quadrant, C4, ZenUML
- [references/config-and-theming.md](references/config-and-theming.md) — Themes, looks, layouts, theme variables, mmdc CLI options, JSON config
- [references/gotchas.md](references/gotchas.md) — Extended pitfalls and fixes for every diagram type
