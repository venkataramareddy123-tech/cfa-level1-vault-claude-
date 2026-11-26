# Antigravity Power-User Playbook for Chapter Notes

This guide explains how to combine **all lectures of a chapter** plus your **Schweser books** into **one unified, deduplicated, visual Obsidian chapter pack** with zero lecture-to-lecture repetition.

---

## 1. Initial Setup Status (All Ready!)

- **Obsidian Desktop (`v1.15.1`):** Installed at `/Users/Danger_Zone/Applications/Obsidian.app` and configured with `cfa-level1-vault`.
- **Visual Clarity Snippet:** `.obsidian/snippets/visual-clarity.css` is active (`--file-line-width: 880px`, `1.75` line-height, distinct Dark/Light heading hierarchy, 1:1 `760px` SVGs, and scrollable math/tables).
- **Schweser Books & TOC Ready:** All 5 `CFA 2020 Level 1 SchweserNotes` PDFs (`Book 1–5`) live inside `00_Inbox/curriculum/schweser/`, indexed in `.agents/skills/chapter-notes/references/schweser-toc.md`.
- **Obsidian & Git Exclusions:** `.obsidian/app.json` and `.gitignore` hide `.agents/`, `_assets/`, `00_Inbox/`, and `GEMINI.md` from Obsidian Search/Graph and Git resets while rendering embedded SVGs inline.
- **Deterministic Linter & Instant Revert:** `.agents/scripts/vault_lint.py` validates formatting/links/SVGs in `<0.1s`, and `.agents/scripts/vault-revert.sh` provides instant scoped or full rollbacks (see `.agents/REVERT-RUNBOOK.md`).
- **Saved Copy-Paste Prompts:** Ready-to-copy prompts live in [[Prompts-Library]] at the top of the vault.

---

## 2. Chapter Synthesis Workflow (One-by-One PDF OR Full Chapter Folder)

When a chapter spans multiple lectures, **never generate separate notes per lecture** (that repeats recaps and splits examples). Keep `02_Subjects/` strictly anchored to taught Lecture PDFs (+ `[[wikilinks]]`) and store deeper Schweser edge cases, calculator drills, and curriculum quizzes in `03_Concepts/`:

```mermaid
%%{init: {"flowchart": {"useMaxWidth": false}, "themeVariables": {"fontSize": "15px"}}}%%
flowchart TD
    A["1. Drop Lecture PDF(s) in chat or 00_Inbox/slides/"] --> B["2. Extract + Check Existing Chapter Note & Schweser"]
    B --> C["3. Merge Clean Two-Layer Pack + 760px SVGs"]
    C --> D["4. Two-Sided Auditor + vault_lint.py + PNG Check"]
```

### Option A: One PDF at a Time (New Chapter OR Continuation)
1. Drag the PDF into Antigravity chat (or put it inside `00_Inbox/slides/`).
2. Paste **Prompt 1** from [[Prompts-Library]] and fill in the Subject & Chapter name.
3. For `Lecture 2.pdf` or `Lecture 3.pdf` of the same chapter, run **Prompt 1** again — it reads the existing chapter note first, verifies overlapping slides, backfills any stubs, and merges new material cleanly in place.

### Option B: All Lecture PDFs for a Chapter at Once
- Put all slide PDFs inside `00_Inbox/slides/<chapter_folder>/` (e.g., `00_Inbox/slides/ch02/L1.pdf`, `L2.pdf`) and *(optional)* transcripts in `00_Inbox/transcripts/`.
- Run **Prompt 2** from [[Prompts-Library]], then archive finished slides under `_assets/processed_slides/<chapter_slug>/`.

---

## 3. Antigravity Features for Studying Deeper

| Feature | Best Use Case | Example Prompt |
| :--- | :--- | :--- |
| **`@` Mentions** | Attach a lecture folder or specific chapter note | `Check @02_Subjects/<Subject>/<Chapter-Note>.md against @00_Inbox/curriculum/schweser/` |
| **`/plan`** | Multi-chapter consolidation or full-subject review map | `/plan Create a unified formula sheet across all chapters in this subject` |
| **`/grill-me`** | Stress-test quantitative derivations or design decisions | `/grill-me Quiz and walk me through this chapter's formulas and BA II Plus traps` |
| **`/compact`** | Clear heavy slide image context after finishing a chapter | `/compact` |
| **`/learn`** | Save any new formatting or study preference to `GEMINI.md` | `/learn Always include BA II Plus keystrokes in 03_Concepts/ worked examples` |
| **Interactive HTML (`generative_ui`)** | Interactive sliders, simulators, and timed MCQ drills | `Build an interactive HTML simulator for this chapter's formulas` |
| **`/schedule`** | Recurring spaced-repetition quiz from your vault | `/schedule Every Sunday at 9am quiz me on 10 MCQs from 02_Subjects/` |
