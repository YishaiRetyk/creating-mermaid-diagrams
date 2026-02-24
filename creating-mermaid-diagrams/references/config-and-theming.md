# Configuration & Theming Reference

## Table of Contents

- [Frontmatter in .mmd Files](#frontmatter-in-mmd-files)
- [Themes](#themes)
- [Looks](#looks)
- [Layouts](#layouts)
- [Theme Variables](#theme-variables)
- [Per-Diagram Config Keys](#per-diagram-config-keys)
- [mmdc CLI Options](#mmdc-cli-options)
- [JSON Config File](#json-config-file)

---

## Frontmatter in .mmd Files

Add YAML frontmatter at the top of any `.mmd` file to set config:

```
---
config:
  theme: forest
  look: handDrawn
  layout: elk
---
flowchart TD
    A --> B
```

The frontmatter must be the very first thing in the file (no leading whitespace or blank lines).

---

## Themes

Five built-in themes:

| Theme | Description |
|-------|-------------|
| `default` | Balanced colors, good for most uses |
| `base` | Minimal base — designed for customization via themeVariables |
| `dark` | Dark background with light text |
| `forest` | Green tones |
| `neutral` | Grayscale, good for print and formal docs |

Set via frontmatter `config.theme`, mmdc `-t` flag, or JSON config file.

---

## Looks

Two rendering styles:

| Look | Description |
|------|-------------|
| `classic` | Clean, precise lines (default) |
| `handDrawn` | Sketchy, hand-drawn appearance |

Set via frontmatter `config.look`.

The `handDrawnSeed` (integer, default 0) controls randomization of the hand-drawn style. Change the seed for a different sketch variation.

```
---
config:
  look: handDrawn
  handDrawnSeed: 42
---
```

---

## Layouts

| Layout | Description |
|--------|-------------|
| `dagre` | Default layout engine, good for most diagrams |
| `elk` | Alternative engine, better for complex diagrams with many edges |

**ELK-specific options** (set under `config.elk`):

| Option | Values | Default |
|--------|--------|---------|
| `mergeEdges` | boolean | `false` |
| `nodePlacementStrategy` | SIMPLE, NETWORK_SIMPLEX, LINEAR_SEGMENTS, BRANDES_KOEPF | BRANDES_KOEPF |
| `cycleBreakingStrategy` | GREEDY, DEPTH_FIRST, INTERACTIVE, MODEL_ORDER, GREEDY_MODEL_ORDER | GREEDY_MODEL_ORDER |
| `forceNodeModelOrder` | boolean | `false` |
| `considerModelOrder` | NONE, NODES_AND_EDGES, PREFER_EDGES, PREFER_NODES | NODES_AND_EDGES |

```
---
config:
  layout: elk
  elk:
    mergeEdges: true
    nodePlacementStrategy: NETWORK_SIMPLEX
---
```

---

## Theme Variables

Use the `base` theme with `themeVariables` for full color control:

```
---
config:
  theme: base
  themeVariables:
    primaryColor: "#4C566A"
    primaryTextColor: "#ECEFF4"
    primaryBorderColor: "#434C5E"
    secondaryColor: "#5E81AC"
    tertiaryColor: "#88C0D0"
    lineColor: "#D8DEE9"
    textColor: "#2E3440"
---
```

**Common variables:**
- `primaryColor`, `secondaryColor`, `tertiaryColor` — main palette
- `primaryTextColor`, `secondaryTextColor`, `tertiaryTextColor`
- `primaryBorderColor`, `secondaryBorderColor`, `tertiaryBorderColor`
- `lineColor` — edge/connector color
- `textColor` — default text
- `mainBkg` — main background
- `nodeBorder`, `nodeTextColor`
- `cScale0` through `cScale11` — category colors for pie, journey, etc.
- `darkMode` (boolean) — enable dark mode adjustments

---

## Per-Diagram Config Keys

Each diagram type has its own config section:

| Diagram | Config key | Common options |
|---------|-----------|----------------|
| Flowchart | `flowchart` | `curve`, `padding`, `nodeSpacing`, `rankSpacing`, `htmlLabels` |
| Sequence | `sequence` | `diagramMarginX/Y`, `actorMargin`, `messageAlign`, `mirrorActors` |
| Gantt | `gantt` | `titleTopMargin`, `barHeight`, `barGap`, `sectionFontSize` |
| Class | `class` | `arrowMarkerAbsolute`, `padding` |
| State | `state` | `padding`, `dividerColor`, `titleColor` |
| ER | `er` | `diagramPadding`, `entityPadding`, `stroke`, `fontSize` |
| Pie | `pie` | `textPosition` (0-1) |
| Git Graph | `gitGraph` | `mainBranchName`, `mainBranchOrder`, `showCommitLabel`, `showBranches` |
| Quadrant | `quadrantChart` | `chartWidth`, `chartHeight`, `titleFontSize`, `pointRadius` |
| XY Chart | `xyChart` | `width`, `height`, `titleFontSize` |
| Sankey | `sankey` | `linkColor`, `nodeAlignment` |
| Mindmap | `mindmap` | `padding`, `maxNodeWidth` |
| Architecture | `architecture` | `padding`, `iconSize`, `fontSize` |
| Kanban | `kanban` | `padding`, `sectionFontSize` |
| Radar | `radar` | `chartWidth`, `chartHeight`, `marginTop` |
| Block | `block` | `padding`, `itemSpacing` |
| Packet | `packet` | `padding`, `rowHeight`, `bitsPerRow` |

Example:

```
---
config:
  theme: neutral
  flowchart:
    curve: stepBefore
    nodeSpacing: 30
    rankSpacing: 50
---
```

---

## mmdc CLI Options

Key options for `@mermaid-js/mermaid-cli`:

| Flag | Description | Default |
|------|-------------|---------|
| `-i FILE` | Input .mmd file | (required) |
| `-o FILE` | Output file (.svg, .png, .pdf) | (required) |
| `-t THEME` | Theme name | config default |
| `-b COLOR` | Background color | `white` |
| `-w WIDTH` | Width in pixels (png/pdf) | `800` |
| `-H HEIGHT` | Height in pixels (png/pdf) | `600` |
| `-s SCALE` | Scale factor (png) | `1` |
| `-c FILE` | JSON config file | none |
| `-C FILE` | CSS file | none |
| `-p FILE` | Puppeteer config JSON | none |
| `--iconPacks PACKS` | Icon packs (for architecture diagrams) | none |
| `-q` | Quiet mode | off |

Example with config file:

```bash
npx -p "@mermaid-js/mermaid-cli@11.12.0" mmdc \
  -i diagram.mmd -o diagram.svg \
  -t dark -b transparent -c config.json
```

---

## JSON Config File

For the mmdc `-c` flag, create a JSON file:

```json
{
  "theme": "base",
  "look": "handDrawn",
  "themeVariables": {
    "primaryColor": "#BB2528",
    "primaryTextColor": "#fff"
  },
  "flowchart": {
    "curve": "linear",
    "nodeSpacing": 20
  }
}
```

This is equivalent to the `config` block in YAML frontmatter but passed externally. Useful for consistent theming across multiple diagrams.
