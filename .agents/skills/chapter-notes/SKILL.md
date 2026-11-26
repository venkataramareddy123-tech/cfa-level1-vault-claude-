---
name: chapter-notes
description: >-
  Synthesizes all lecture slide PDFs for an entire chapter (1 or multiple decks)
  together with reference curriculum/textbook PDFs and optional transcripts into
  a single, deduplicated, visually scannable Obsidian chapter note, 1-page cheat
  sheet, atomic concept notes, and vector SVG diagrams.
---

# Chapter Notes Synthesis Workflow

Use this workflow whenever creating or updating notes from one or more class slide PDFs (single lecture or an entire multi-lecture chapter) plus optional textbook/curriculum PDFs and transcripts.

## References & Tooling
- **PDF Tooling:** [pdf_helper.swift](./scripts/pdf_helper.swift) (use compiled `./scripts/pdf_helper` if present, else `swift ./scripts/pdf_helper.swift`)
- **Visual Grammar:** [visual-patterns.md](./references/visual-patterns.md)
- **Obsidian Templates:** [note-templates.md](./references/note-templates.md)

---

## Step 1: Inventory & Preflight All Chapter Sources
1. Collect every file supplied for the chapter (`00_Inbox/slides/`, `00_Inbox/curriculum/`, `00_Inbox/transcripts/`).
2. Run `pdf_helper info` on **every** PDF to check page counts, TOC/outlines, and whether each file is image-based or text-searchable.
3. **Image-based or low-OCR slide PDFs:** Split each deck into `<=10`-page chunks inside `_assets/chunks/<deck_slug>/`:
   ```bash
   .agents/skills/chapter-notes/scripts/pdf_helper split "<slide_pdf>" "_assets/chunks/<deck_slug>" --chunk-size 10
   ```
4. **Text-searchable curriculum/textbook PDFs:** Use `pdf_helper search` and `pdf_helper info` (TOC) to find the exact chapter page range, then run `extract-text --range <start>-<end>` (plus `read_file` on figure/chart pages).

---

## Step 2: Parallel Multi-Lecture Extraction (Map Phase)
When a chapter spans **multiple lecture PDFs** (or >25 total slides):
1. Use `run_workflow` (or parallel `research` subagents) to extract structured notes from every lecture's chunks concurrently.
2. Each extractor agent reads its assigned chunks visually via `read_file` and returns:
   - Lecture topic sequence & section headings
   - Core definitions, formulas, and mechanisms
   - Concrete numerical examples (marking partial/continued examples explicitly)
   - Unambiguous teacher signals (`SKIP`, `IMP`, deferred topics)
   - Questions/diagrams where spoken transcript context is missing

---

## Step 3: Deduplicate & Merge Into One Chapter Spine (Reduce Phase)
Before writing any Markdown:
1. Build **one unified chapter outline anchored strictly to the lecture's taught sequence** for that chapter. Map matching Schweser details only onto taught sections; place any untaught Schweser-only material in `03_Concepts/` or a bottom `## Supplementary Curriculum Notes` block (never mid-chapter, and never expand `SKIP`-marked topics mid-flow).
2. **Eliminate continuation overlap:** Merge lecture-start recaps, repeated definitions, and split examples that began in Lecture `k` and finished in Lecture `k+1` into a single cohesive section.
3. **Filter fragmented handwriting:** Ignore out-of-context scribbles unless a transcript clarifies them; illustrate the concept with a clean, self-contained example grounded in the slide + reference material.
4. **Synthesize un-annotated slides:** Cover printed reading/summary slides cleanly so nothing in the chapter is missed.
5. **Cross-lecture overlap & incremental continuation:** Whenever a lecture continues an existing chapter or closes a prior chapter before starting a new one, inspect all affected Master Note(s), Cheat Sheet(s), diagrams, and `03_Concepts/` files. Verify every overlapping slide against the actual prose/tables inside the prior Master Note (do NOT assume an earlier lecture covered it completely); backfill any missing formulas, definitions, or examples in place while deduplicating true repeats.

---

## Step 4: Generate Visual Assets & Obsidian Chapter Pack
Follow [visual-patterns.md](./references/visual-patterns.md) and [note-templates.md](./references/note-templates.md):
1. **Create large-print `.svg` vector visuals** under `_assets/diagrams/<chapter_slug>/` with explicit `width="760" height="<H>"` and `viewBox="0 0 760 <H>"` (`>=14px` minimum labels, `15–16px` body text, `18–20px` titles, single-focus stacked panels preferred). Embed with `![[_assets/diagrams/<chapter_slug>/<file>.svg|760]]`.
2. **Enforce Anti-Textbook Formatting Without Losing Facts:** Max `3` consecutive bullets, `0` nested explanation bullets, `<=15` words per bullet, `<=5` rows per table. Never drop a slide fact or hide core definitions inside collapsed toggles just to save words; reserve `> [!example]-` collapsibles for multi-step worked schedules.
3. **Preserve 100% of Taught Slide Content First:** Every printed bullet, definition, accounting classification (e.g., liabilities on balance sheet), use of funds, example, and teacher signal (`SKIP`, `IMP`) must be explicitly visible in the Master Chapter Note itself alongside `03_Concepts/` deep links.
4. Write:
   - **Master Chapter Note:** `02_Subjects/<Subject>/<CODE>-<Chapter-Title>.md`
   - **1-Page Chapter Cheat Sheet:** `02_Subjects/<Subject>/<CODE>-<Chapter-Title>-Cheat-Sheet.md`
   - **Deep Concept Guides:** `03_Concepts/<Concept>.md` (Schweser/curriculum-backed, structured with scannable tables and collapsible `> [!example]-` blocks).
   - **Update Roadmap:** Link the chapter pack in `01_MOC/CFA-Level-1-Roadmap.md`.

---

## Step 4.5: Independent Coverage Auditor Gate
1. Spawn a separate subagent (`invoke_subagent` with `research` or `self`) passing:
   - The **cumulative cross-lecture slide inventory (`Lecture 1` through `Lecture k`)** plus textbook/Schweser topic checklist.
   - Paths to **all affected Master Chapter Notes** (prior bridged chapter + current chapter), Cheat Sheets, and `03_Concepts/` guides.
2. Require the auditor to output a **Slide-Bullet-by-Bullet Coverage & Scope Matrix (`L1..Lk`)** failing BOTH:
   - **Missing / Buried Slide Content:** Any individual slide bullet, definition, balance-sheet/use-of-funds rule, numerical example, or `SKIP`-slide definition omitted, hidden in a collapsed toggle, or offloaded solely to a `[[wikilink]]` / SVG.
   - **Intrusive Mid-Chapter Detours:** Any untaught Schweser/other-reading section or `SKIP`-marked deep dive injected into the middle of the lecture sequence instead of `03_Concepts/` or bottom supplementary notes.
3. Resolve every flagged gap before moving to Step 5.

---

## Step 5: Visual PNG Render Check & Cleanup
1. Run `render_svg --width 760` on every generated `.svg` under `_assets/diagrams/<chapter_slug>/` to render PNGs inside `_assets/previews/`.
2. Inspect **every rendered PNG** with `read_file` to verify crisp readable text, zero overlapping labels, zero clipped text, and clean margins. Fix coordinates and re-render until visually verified, then delete `_assets/previews/` and `_assets/chunks/`.
3. Validate YAML frontmatter, balanced fences, math delimiters, and `[[wikilinks]]`.
