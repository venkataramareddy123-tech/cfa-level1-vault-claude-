# Visual Grammar for Scannable Obsidian Notes

Design every chapter note so a 5-second glance reveals the structure, direction, and math without zooming or reading dense text.

---

## 1. Large-Print Vector Diagrams (`.svg` Embeds) — Preferred for Rich Visuals

Use clean vector `.svg` diagrams stored in `_assets/diagrams/<chapter_slug>/<diagram>.svg` and embedded with explicit width `![[_assets/diagrams/<chapter_slug>/<diagram>.svg|760]]` for:
- Chapter overview / concept maps (>5 nodes)
- Cash-flow & maturity timelines
- Curves, payoff diagrams, and yield/spread charts
- Multi-card comparison visuals

### SVG Readability & Sizing Checklist
- **Explicit 760px Dimensions Required:** Always declare BOTH `width="760" height="<height>"` and `viewBox="0 0 760 <height>"` on the root `<svg>` element so Obsidian renders at ~1:1 reading scale without downscaling text or reverting to `300px` fallback.
- **Large-Print Typography:** Titles **`18px–20px`**, body labels **`15px–16px`**, minimum micro-annotations **`>=14px`** (`NEVER 12px or 13px`).
- **Single-Focus Stacked Panels:** Prefer stacking 2 full-width `720px` cards vertically rather than squeezing two `350px` panels side by side.
- **Dark-mode safe contrast:** Self-contained rounded panel (`#161b22` fill, `#30363d` stroke, `#e6edf3` primary text, `#9ca3af` secondary text, `#58a6ff` / `#3fb950` / `#d29922` / `#f85149` semantic accents).
- **Visual PNG Verification:** Always render to PNG via `render_svg --width 760` and inspect with `read_file` before delivery.

---

## 2. Compact Mermaid Rules (Small Flows Only)

Only use Mermaid for simple linear or 2-branch flows (`<= 5` nodes, vertical `flowchart TD`, short labels). Always include the `init` header:

````markdown
```mermaid
%%{init: {"flowchart": {"useMaxWidth": false}, "themeVariables": {"fontSize": "15px"}}}%%
flowchart TD
    A["Trigger Event"] -->|"Condition 1"| B["Outcome A"]
    A -->|"Condition 2"| C["Outcome B"]
```
````

---

## 3. Prohibited Patterns
- **Never** use wide fenced `text` blocks (`>55` chars) for ASCII timelines, comparison boxes, or diagrams — Obsidian wraps long lines mid-sentence.
- **Never** dump 8+ horizontal Mermaid nodes on one row — Obsidian scales the diagram down until fonts are unreadable.

---

## 4. Tables, Formulas & Callout Language

- **Airy Table Rule:** Max `6–8` words per cell, `1` idea per cell (never pack multiple facts with semicolons `;`), max `5` rows per table. Leave a blank line above and below every table.
- **Heading-Only Bold Rule:** Reserve `**bold**` strictly for headings (`#`, `##`, `###`) and table column headers — keep body sentences, bullets, and table cells unbolded so headings jump out immediately.
- **Paragraph & Bullet Rhythm:** Max `1–2` short sentences per paragraph; max `3` consecutive bullets (`0` nested bullets). Separate distinct blocks with blank lines so the reader's eye glides cleanly.
- **Formula Card:**
  ```markdown
  > [!abstract] Formula: <Name>
  > $$\text{Metric} = \frac{\text{Numerator}}{\text{Denominator}}$$
  >
  > **Intuition:** 1 crisp sentence.
  ```
- **Callout Meanings:**
  - `> [!abstract]` Core formula or 1-line concept
  - `> [!tip]` Intuition or memory hook
  - `> [!warning]` Common exam trap
  - `> [!info]` Teacher directive or collapsible reference detail (`> [!info]-`)
  - `> [!example]-` Collapsible worked numerical example (keeps main view uncluttered!)
  - `> [!question]-` Collapsible self-test MCQ (paired with `> [!success]-` solution)
