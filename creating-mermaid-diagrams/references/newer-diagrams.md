# Newer & Less-Common Diagram Syntax Reference

Quick reference for diagram types that may be less familiar. Each section shows the keyword, core syntax, and a working example.

## Table of Contents

- [Architecture (REQUIRES architecture-beta)](#architecture)
- [Radar (REQUIRES radar-beta)](#radar)
- [Treemap](#treemap)
- [Kanban](#kanban)
- [Sankey](#sankey)
- [Packet](#packet)
- [Block](#block)
- [XY Chart](#xy-chart)
- [Quadrant Chart](#quadrant-chart)
- [C4 Diagrams (5 variants)](#c4-diagrams)
- [ZenUML (external package)](#zenuml)

---

## Architecture

**Keyword:** `architecture-beta` (the `-beta` suffix is REQUIRED — the parser grammar demands the literal string)

Gated by `includeLargeFeatures` (enabled by default in standard mermaid builds).

**Syntax elements:**
- `group {id}({icon})[{title}]` — container group
- `group {id}({icon})[{title}] in {parent}` — nested group
- `service {id}({icon})[{title}]` — service node
- `service {id}({icon})[{title}] in {parent}` — service inside group
- `junction {id}` or `junction {id} in {parent}` — routing junction
- `{id}:{edge} {<}?--{>}? {edge}:{id}` — edge between nodes
  - Edge directions: `T` (top), `B` (bottom), `L` (left), `R` (right)
  - Arrow heads: `-->` (right arrow), `<--` (left arrow), `<-->` (both), `--` (no arrow)
- `{group}` modifier on edge target to route to a group boundary

**Built-in icons:** `cloud`, `database`, `disk`, `internet`, `server`
**Custom icons:** Any iconify icon as `icon-set:icon-name` (200k+ icons)

```
architecture-beta
    group api(cloud)[API]

    service db(database)[Database] in api
    service web(server)[Web Server] in api
    service gw(internet)[Gateway]

    gw:B --> T:web
    web:L --> R:db
```

---

## Radar

**Keyword:** `radar-beta` (the `-beta` suffix is REQUIRED — both the detector and grammar demand it)

**Syntax elements:**
- `title Title Text` — optional title
- `axis id1["Label 1"], id2["Label 2"], ...` — define axes (minimum 3 recommended)
- `curve id["Name"]{val1, val2, val3}` — positional values (order matches axis order)
- `curve id["Name"]{axisId1: val, axisId2: val}` — key-value pairs
- `max N` — maximum axis value (default: auto)
- `min N` — minimum axis value (default: 0)
- `graticule polygon` or `graticule circle` — grid shape (default: circle)
- `showLegend` — show legend (default: true)
- `ticks N` — number of grid rings (default: 5)

```
radar-beta
    title Skill Assessment
    axis html["HTML"], css["CSS"], js["JavaScript"], py["Python"], sql["SQL"]
    curve dev["Developer A"]{4, 3, 5, 2, 4}
    curve dev2["Developer B"]{2, 5, 3, 4, 3}
    max 5
    graticule polygon
```

---

## Treemap

**Keyword:** `treemap-beta`

**Syntax elements:**
- Hierarchy defined by indentation (spaces or tabs)
- Parent nodes: `"Name"` (quoted string, no value)
- Leaf nodes: `"Name": value` (quoted string with numeric value)
- Styling: `:::className` after the node
- `classDef className fill:color,color:fontcolor,stroke:strokecolor;`

```
treemap-beta
    "All Products"
        "Electronics"
            "Phones": 45
            "Laptops": 30
        "Clothing"
            "Shirts": 20
            "Pants": 15
        "Books": 10
```

**Caveats:** All node names must be quoted. Values only on leaf nodes. Very small values are hard to see.

---

## Kanban

**Keyword:** `kanban`

**Syntax elements:**
- Columns at base indentation: `columnId[Column Title]`
- Tasks indented under columns: `taskId[Task Description]`
- Metadata on tasks: `taskId[Desc]@{ ticket: MC-123, assigned: 'name', priority: 'High' }`
- Priority values: `Very High`, `High`, `Low`, `Very Low`
- `ticketBaseUrl` config makes ticket numbers clickable (replaces `#TICKET#` in URL)

```
kanban
    todo[To Do]
        id1[Design landing page]
        id2[Write API docs]@{ ticket: MC-101, priority: 'High' }
    progress[In Progress]
        id3[Build auth module]@{ assigned: 'alice', priority: 'Very High' }
    done[Done]
        id4[Set up CI/CD]@{ ticket: MC-99 }
```

**Caveats:** Indentation is significant. IDs must be unique. Priority values are case-sensitive.

---

## Sankey

**Keyword:** `sankey-beta` (also accepts `sankey`)

**Format:** CSV with exactly 3 columns: `source,target,value`

**Rules:**
- One flow per line
- Use `%%` for comments
- Wrap names containing commas in double quotes: `"Name, Inc."`
- Double quotes inside quoted strings: `"He said ""hi"""`
- Empty lines allowed for spacing

**Config options:** `linkColor` (source|target|gradient|hex), `nodeAlignment` (justify|center|left|right)

```
sankey-beta
%% Energy flows
Source A,Process 1,100
Source B,Process 1,50
Process 1,Output X,80
Process 1,Output Y,70
```

**Caveats:** Must be exactly 3 columns per line. No trailing commas. No header row.

---

## Packet

**Keyword:** `packet-beta` (also accepts `packet`)

**Syntax elements:**
- Range format: `start-end: "Label"` — explicit bit range
- Bit count format (v11.7.0+): `+count: "Label"` — auto-increment from previous field
- Optional title: `title Packet Name`
- Can mix both formats

```
packet-beta
    title TCP Header
    0-15: "Source Port"
    16-31: "Destination Port"
    32-63: "Sequence Number"
    64-95: "Acknowledgment Number"
    +4: "Data Offset"
    +6: "Reserved"
    +6: "Flags"
    112-127: "Window Size"
```

**Caveats:** Bit ranges must not overlap. `+N` format only works in mermaid v11.7.0+.

---

## Block

**Keyword:** `block-beta` (also accepts `block`)

**Syntax elements:**
- `columns N` — set column count (default: auto)
- `id["Label"]` — block with label
- Shapes: `("round")`, `(["stadium"])`, `[["subroutine"]]`, `[("cylinder")]`, `(("circle"))`, `{"diamond"}`, `{{"hexagon"}}`, `>asymmetric]`
- `space` or `space:N` — empty space (spanning N columns)
- `id:N` — block spanning N columns
- `block:id ... end` — nested composite block
- `blockArrowId<["Label"]>(direction)` — block arrows (right/left/up/down)
- `id1 --> id2` or `id1 -- "label" --> id2` — edges
- `style id fill:#color` and `classDef`/`class` for styling

```
block-beta
    columns 3
    a["Frontend"]:2 space
    b["API"] c["Auth"] d["Cache"]
    space:2 e[("Database")]

    a --> b
    b --> c
    b --> d
    d --> e
```

**Caveats:** Use `end` keyword to close nested `block:id` blocks. Full control over positioning via columns.

---

## XY Chart

**Keyword:** `xychart-beta` (also accepts `xychart`)

**Syntax elements:**
- `title "Chart Title"`
- `xychart horizontal` — for horizontal orientation
- `x-axis "Label" [cat1, "cat 2", cat3]` — categorical x-axis
- `x-axis "Label" min --> max` — numeric x-axis
- `y-axis "Label" min --> max` — numeric y-axis (auto if omitted)
- `bar [v1, v2, v3]` — bar series
- `line [v1, v2, v3]` — line series
- Multiple bar/line series supported

```
xychart-beta
    title "Monthly Revenue"
    x-axis [Jan, Feb, Mar, Apr, May]
    y-axis "Revenue ($K)" 0 --> 100
    bar [30, 45, 60, 55, 80]
    line [25, 40, 55, 50, 75]
```

**Caveats:** Multi-word categories need quotes. Supports positive, negative, and decimal values.

---

## Quadrant Chart

**Keyword:** `quadrantChart`

**Syntax elements:**
- `title Text`
- `x-axis "Left Label" --> "Right Label"`
- `y-axis "Bottom Label" --> "Top Label"`
- `quadrant-1 Text` through `quadrant-4 Text`
  - 1=top-right, 2=top-left, 3=bottom-left, 4=bottom-right
- `Point Name: [x, y]` — values must be 0.0–1.0
- Point styling: `Point:::className: [x, y]` or inline `Point: [x, y] color: #hex, radius: N`
- `classDef className color: #hex, radius: N, stroke-color: #hex, stroke-width: Npx`

```
quadrantChart
    title Priority Matrix
    x-axis Low Effort --> High Effort
    y-axis Low Impact --> High Impact
    quadrant-1 Do First
    quadrant-2 Schedule
    quadrant-3 Delegate
    quadrant-4 Eliminate
    Task A: [0.2, 0.8]
    Task B: [0.7, 0.9]
    Task C: [0.8, 0.3]
    Task D: [0.3, 0.2]
```

**Caveats:** All coordinate values must be in range 0.0–1.0. Quadrant numbering starts top-right.

---

## C4 Diagrams

**Keywords:** `C4Context`, `C4Container`, `C4Component`, `C4Dynamic`, `C4Deployment`

**Common syntax (function-call style, NOT graph edges):**

Elements:
- `Person(id, "Name", "Description")`
- `Person_Ext(id, "Name", "Description")` — external person
- `System(id, "Name", "Description")`
- `System_Ext(id, "Name")` — external system
- `SystemDb(id, "Name")`, `SystemQueue(id, "Name")`
- `Container(id, "Name", "Tech", "Description")`
- `ContainerDb(id, "Name", "Tech")`
- `Component(id, "Name", "Tech", "Description")`

Boundaries:
- `Enterprise_Boundary(id, "Label") { ... }`
- `System_Boundary(id, "Label") { ... }`
- `Container_Boundary(id, "Label") { ... }`

Relationships:
- `Rel(from, to, "Label", "Technology")`
- `Rel_U`, `Rel_D`, `Rel_L`, `Rel_R` — directional
- `BiRel(from, to, "Label")`

Styling:
- `UpdateElementStyle(id, $bgColor="color", $fontColor="color")`
- `UpdateRelStyle(from, to, $textColor="color", $lineColor="color")`
- `UpdateLayoutConfig($c4ShapeInRow="N", $c4BoundaryInRow="N")`

```
C4Context
    title System Context
    Person(user, "User", "A customer")
    System(web, "Web App", "Main application")
    System_Ext(email, "Email Service", "Sends emails")

    Rel(user, web, "Uses", "HTTPS")
    Rel(web, email, "Sends emails", "SMTP")
```

**Caveats:** Uses function-call syntax, not `-->` edges. Layout controlled by statement order. Descriptions support `<br/>`.

---

## ZenUML

**Keyword:** `zenuml`

**IMPORTANT:** Requires external package `@mermaid-js/mermaid-zenuml`. Not part of core mermaid.

**Syntax (programming-language style, different from native sequenceDiagram):**
- `A.method()` — sync message
- `A->B: message` — async message
- `new Object` — creation
- `a = A.method()` — reply via assignment
- `A.method() { return result }` — reply via return
- Loops: `while(cond) { ... }`, `for(...)`, `forEach`, `loop`
- Alt: `if(cond) { ... } else if { ... } else { ... }`
- `opt { ... }`, `par { ... }`, `try { ... } catch { ... } finally { ... }`
- `// comment` for comments
- `@Actor Name`, `@Database Name` for participant annotators

```
zenuml
    @Actor User
    @Database DB
    User->App: Request
    App.query() {
        DB.select()
        return data
    }
```

**Caveats:** Completely different syntax from mermaid's native `sequenceDiagram`. Requires lazy-loading the external ZenUML module.
