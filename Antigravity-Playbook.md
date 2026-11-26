# Antigravity Power-User Playbook for Chapter Notes

This guide explains how to combine **all lectures of a chapter** plus your **Schweser books** into **one unified, deduplicated, visual Obsidian chapter pack** with zero lecture-to-lecture repetition.

---

## 1. Initial Setup Status (All Ready!)

- **Obsidian Desktop (`v1.15.1`):** Installed at `/Users/Danger_Zone/Applications/Obsidian.app` and configured with `cfa-level1-vault`.
- **Visual Clarity Snippet:** `.obsidian/snippets/visual-clarity.css` is active (`--file-line-width: 880px`, `1.75` line-height, distinct sky-blue/emerald heading hierarchy, full-width `760px` SVGs, and spacious tables).
- **Schweser Books Staged:** All 5 `CFA 2020 Level 1 SchweserNotes` PDFs (`Book 1–5`) are ready inside `00_Inbox/curriculum/schweser/`.
- **Obsidian Exclusions:** `.obsidian/app.json` hides `.agents/`, `_assets/`, and `GEMINI.md` from Search and Graph View while rendering embedded SVGs inline.
- **Antigravity Active Workspace:** Open `/Users/Danger_Zone/Documents/cfa-level1-vault` as your **Active Workspace** in Antigravity (`Projects` sidebar) so `GEMINI.md` and the `chapter-notes` skill activate automatically in every chat.
- **Saved Copy-Paste Prompts:** Ready-to-copy prompts live in [[Prompts-Library]] at the top of the vault.

---

## 2. Chapter Synthesis Workflow (One-by-One PDF OR Full Chapter Folder)

When a chapter spans 2, 3, or 5 lectures, **never generate separate notes per lecture** (that repeats recaps and splits examples). Feed either all lectures together OR one lecture PDF at a time into the same Master Chapter Note:

```mermaid
%%{init: {"flowchart": {"useMaxWidth": false}, "themeVariables": {"fontSize": "15px"}}}%%
flowchart TD
    A["1. Drop Lecture PDF(s) in chat or 00_Inbox/slides/"] --> B["2. Extract + Check Existing Chapter Note & Schweser"]
    B --> C["3. Deduplicate & Merge Into One Chapter Pack + 760px SVGs"]
    C --> D["4. Coverage Auditor Subagent + PNG Visual Check"]
```

### Option A: One PDF at a Time (New Chapter OR Continuation)
1. Drag the PDF into Antigravity chat (or put it inside `00_Inbox/slides/`).
2. Paste **Prompt 1** from [[Prompts-Library]] and fill in the Subject & Chapter name.
3. For `Lecture 2.pdf` or `Lecture 3.pdf` of the same chapter, run **Prompt 1** again — it reads the existing chapter note first, skips repeated Lecture 1 recaps, and merges new material cleanly in place.

### Option B: All Lecture PDFs for a Chapter at Once
- Put all slide PDFs inside `00_Inbox/slides/<chapter_folder>/` (e.g., `00_Inbox/slides/fi_ch02/L1.pdf`, `L2.pdf`, `L3.pdf`) and *(optional)* transcripts in `00_Inbox/transcripts/`.
- Run **Prompt 2** from [[Prompts-Library]].

---

## 3. Antigravity Features for Studying Deeper

| Feature | Best Use Case | Example Prompt |
| :--- | :--- | :--- |
| **`@` Mentions** | Attach a lecture folder or specific chapter note | `Check @02_Subjects/07_Fixed_Income/... against @00_Inbox/curriculum/schweser/` |
| **`/plan`** | Multi-chapter consolidation or full-subject review map | `/plan Create a unified formula sheet across Fixed Income Readings 42–47` |
| **`/boost`** | Tough quantitative derivations or step-by-step math | `/boost Walk me visually through Duration and Convexity with BA II Plus steps` |
| **`/compact`** | Clear heavy slide image context after finishing a chapter | `/compact` |
| **`/learn`** | Save any new formatting or study preference to `GEMINI.md` | `/learn Always include BA II Plus keystrokes in collapsible worked examples` |
| **Interactive HTML (`generative_ui`)** | Interactive sliders, simulators, and timed MCQ drills | `Build an interactive HTML simulator for this chapter's formulas` |
| **`/schedule`** | Recurring spaced-repetition quiz from your vault | `/schedule Every Sunday at 9am quiz me on 10 MCQs from 02_Subjects/` |
