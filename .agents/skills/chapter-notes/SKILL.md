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
- **PDF Tooling:** `.agents/skills/chapter-notes/scripts/pdf_helper` (source: [pdf_helper.swift](./scripts/pdf_helper.swift))
- **SVG Renderer:** `.agents/skills/chapter-notes/scripts/render_svg` (source: [render_svg.swift](./scripts/render_svg.swift)) — always invoke standalone with `BypassSandbox: true`
- **Deterministic Linter:** `.agents/scripts/vault_lint.py` (run before finalizing; `0` errors required)
- **Curriculum Page Index:** [schweser-toc.md](./references/schweser-toc.md)
- **Visual Grammar:** [visual-patterns.md](./references/visual-patterns.md)
- **Obsidian Templates:** [note-templates.md](./references/note-templates.md)

---

## Step 1: Inventory & Preflight All Chapter Sources
1. Collect every file supplied for the chapter (`00_Inbox/slides/`, `00_Inbox/curriculum/`, `00_Inbox/transcripts/`).
2. Run `pdf_helper info <pdf> --quick` on **every** PDF to check page counts and whether each file is `IMAGE_BASED`, `MIXED`, or `TEXT_SEARCHABLE`.
3. **Split-Chapter & Transcript Triage:** Check whether any single slide deck closes a prior chapter before opening a new chapter, and match any supplied transcripts to their exact lecture decks by filename/timestamps before extracting.
4. **Image-based or low-OCR slide PDFs:** Split each deck into `<=10`-page chunks inside `_assets/chunks/<deck_slug>/`:
   ```bash
   .agents/skills/chapter-notes/scripts/pdf_helper split "<slide_pdf>" "_assets/chunks/<deck_slug>" --chunk-size 10
   ```
5. **Curriculum/textbook PDFs:** Look up the reading page range in [schweser-toc.md](./references/schweser-toc.md) (or run `pdf_helper toc "<pdf>"`). Run `extract-text --range <start>-<end>` for text-searchable ranges, or `split` + visual `read_file` for image-scanned ranges.

---

## Step 2: Parallel Multi-Lecture Extraction (Map Phase)
When a chapter spans **multiple lecture PDFs** (or `>25` total slides):
1. Define a read-only extractor subagent via `define_subagent` (or orchestrate with `run_workflow`) to extract structured notes from every lecture's chunks concurrently.
2. Each extractor reads its assigned chunks visually via `read_file` and returns:
   - Lecture topic sequence, slide numbers, & section headings
   - Core definitions, formulas, classifications, and mechanisms
   - Concrete numerical examples (marking partial/continued examples explicitly)
   - Unambiguous teacher signals (`SKIP`, deferred pointers, high-emphasis markers)
   - Questions/diagrams where spoken transcript context is missing

---

## Step 3: Deduplicate & Merge Into Two Clean Layers (Reduce Phase)
Before writing any Markdown:
1. **Enforce Two-Layer Separation:**
   - **`02_Subjects/` (Master Chapter Note + Cheat Sheet):** Anchor strictly to the lecture's taught sequence for that chapter (`100%` of taught slides, definitions, examples, and teacher directives) + clean `[[wikilinks]]`. Keep untaught Schweser/textbook details, extra calculator drills, and out-of-chapter topics out of Master Notes and Cheat Sheets.
   - **`03_Concepts/` (Deep Concept Guides):** Map Schweser/curriculum depth, edge cases, financial-calculator workflows, terminology updates (e.g., newer slide terms vs. older curriculum editions), and deduplicated module quizzes cleanly here.
2. **Eliminate Continuation Overlap:** Merge lecture-start recaps, repeated definitions, and split examples that began in Lecture `k` and finished in Lecture `k+1` into one cohesive section.
3. **Cross-Lecture Overlap & Incremental Continuation:** Whenever a lecture continues an existing chapter or closes a prior chapter before starting a new one, inspect all affected Master Note(s), Cheat Sheet(s), diagrams, and `03_Concepts/` files. Verify every overlapping slide against the actual prose/tables inside the prior Master Note (do NOT assume an earlier lecture covered it completely); backfill missing items in place while deduplicating repeats.
4. **Filter Ambiguous Handwriting & Cover Un-Annotated Slides:** Ignore fragmented out-of-context scribbles unless a transcript clarifies them; integrate trailing un-annotated printed slides cleanly.

---

## Step 4: Generate Visual Assets & Obsidian Chapter Pack
Follow [visual-patterns.md](./references/visual-patterns.md) and [note-templates.md](./references/note-templates.md):
1. **Create large-print `.svg` vector visuals** under `_assets/diagrams/<chapter_slug>/` with explicit `width="760" height="<H>"` and `viewBox="0 0 760 <H>"` (`>=14px` minimum labels, `15–16px` body text, `18–20px` titles, stacked panels preferred). Embed with `![[_assets/diagrams/<chapter_slug>/<file>.svg|760]]`.
2. **Enforce Anti-Textbook Formatting Without Losing Facts:** Max `3` consecutive bullets, `0` nested explanation bullets, `<=15` words per bullet, `<=5` data rows per table (`<=8w` target, `<=15w` hard cap), zero `;` multi-fact cramming, heading-only bold. Keep core slide definitions and `SKIP` notices **visible** in the main note; reserve `> [!example]-` for multi-step calculations.
3. Write:
   - **Master Chapter Note:** `02_Subjects/<Subject>/<CODE>-<Chapter-Title>.md`
   - **1-Page Chapter Cheat Sheet:** `02_Subjects/<Subject>/<CODE>-Cheat-Sheet.md`
   - **Deep Concept Guides:** `03_Concepts/<Concept>.md` (curriculum/Schweser-backed, deduplicated quizzes, calculator workflows)
   - **Update Roadmap:** Link the chapter pack in `01_MOC/CFA-Level-1-Roadmap.md` (`los_verified: false` unless official syllabus PDFs are present in `00_Inbox/`).

---

## Step 4.5: Two-Sided Coverage Auditor Gate (Max `2` Retry Loops)
1. Spawn an independent Coverage Auditor subagent (`define_subagent` + `invoke_subagent`) passing:
   - The **cumulative cross-lecture slide inventory (`Lecture 1..Lk`)** plus curriculum/Schweser checklist.
   - Paths to **all affected `02_Subjects/` Master Notes, Cheat Sheets, and `03_Concepts/` guides**.
2. Require a **Slide-Bullet-by-Bullet Coverage & Separation Matrix (`L1..Lk`)** failing BOTH:
   - **Missing / Buried Slide Content:** Any slide bullet, definition, rule, numerical example, or `SKIP`-slide definition omitted, collapsed, or offloaded solely to a `[[wikilink]]` / SVG.
   - **Two-Layer Bleed-In:** Any untaught Schweser/textbook section, extra calculator drill, or `SKIP`-expanded deep dive injected into `02_Subjects/` instead of `03_Concepts/`.
3. Resolve all flagged gaps and re-audit (capped at `2` fix-and-verify loops).

---

## Step 5: Deterministic Lint, PNG Render Check & Obsidian Reload (Max `2` Retry Loops)
1. Run `.agents/scripts/vault_lint.py` — fix all errors (`0` errors required: YAML, fences, math `$`, `;`, heading-only bold, table/bullet limits, wikilinks, SVG XML/bounds/orphans).
2. Batch-render every `.svg` under `_assets/diagrams/<chapter_slug>/` via standalone command (`BypassSandbox: true`):
   ```bash
   .agents/skills/chapter-notes/scripts/render_svg --out-dir _assets/previews _assets/diagrams/<chapter_slug>/*.svg --width 760
   ```
3. Inspect **every rendered PNG** via `read_file` to verify crisp readable text, zero overlapping labels, zero clipped borders, and clean spacing. Fix coordinates and re-render until clean (max `2` fix loops).
4. Delete `_assets/previews/` and `_assets/chunks/`. Move finished chapter slide PDFs from `00_Inbox/slides/` to `_assets/processed_slides/<chapter_slug>/` (never delete them if future cross-lecture continuation is possible).
5. Re-run `.agents/scripts/vault_lint.py` (`0` errors) and reload Obsidian (`open "obsidian://open?vault=cfa-level1-vault"`, standalone `BypassSandbox: true`).
