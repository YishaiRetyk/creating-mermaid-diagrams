# creating-mermaid-diagrams

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill for creating and rendering [Mermaid](https://mermaid.js.org/) diagrams. Ask Claude to create any diagram and it will write the `.mmd` file, render it to SVG, and hand you the result.

## What it does

When you ask Claude Code to create a diagram, flowchart, sequence diagram, architecture diagram, or any other visualization, this skill gives it:

- **Syntax knowledge** for all 25+ Mermaid diagram types, including newer ones like `architecture-beta`, `radar-beta`, and `treemap-beta`
- **Render scripts** that call `@mermaid-js/mermaid-cli` via npx — no global install needed
- **Gotcha awareness** — known pitfalls for every diagram type so Claude avoids common mistakes
- **Theming & config** guidance for customizing colors, layouts, and styles

## Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI
- [Node.js](https://nodejs.org/) (v18+) — needed for npx to run mermaid-cli

Mermaid-cli itself is downloaded automatically on first render (~200 MB for bundled Chromium). No manual install required.

## Usage

Just ask Claude Code to create a diagram:

```
> create a sequence diagram showing the OAuth 2.0 authorization code flow

> make a flowchart of our CI/CD pipeline

> diagram the database schema for the users and orders tables
```

Claude will write a `.mmd` file, render it to SVG, and give you the path to the output.

### Direct script usage

The scripts can also be used standalone:

```bash
# Render a single diagram
~/.claude/skills/creating-mermaid-diagrams/scripts/render.sh input.mmd output.svg

# Render with options
~/.claude/skills/creating-mermaid-diagrams/scripts/render.sh input.mmd output.svg \
  --theme dark --background transparent

# Validate syntax without rendering
~/.claude/skills/creating-mermaid-diagrams/scripts/validate.sh input.mmd

# Batch render all .mmd files in a directory
~/.claude/skills/creating-mermaid-diagrams/scripts/batch-render.sh ./diagrams/ ./output/
```

## Supported diagram types

Flowchart, Sequence, Class, State, ER, Gantt, Pie, Git Graph, User Journey, Mindmap, Timeline, Requirement, Quadrant, C4 (Context/Container/Component/Dynamic/Deployment), Kanban, Sankey, Packet, XY Chart, Block, Treemap, Architecture, Radar, and ZenUML.

See [SKILL.md](SKILL.md) for the full keyword table and syntax details.

## Structure

```
creating-mermaid-diagrams/
├── SKILL.md                          # Skill entry point (loaded by Claude Code)
├── scripts/
│   ├── render.sh                     # Render .mmd → .svg
│   ├── validate.sh                   # Validate mermaid syntax
│   └── batch-render.sh               # Batch render a directory
└── references/
    ├── config-and-theming.md         # Themes, layouts, variables, CLI options
    ├── gotchas.md                    # Pitfalls and fixes per diagram type
    └── newer-diagrams.md             # Syntax for newer diagram types
```
