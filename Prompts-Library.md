---
topic: Prompts Library
subject: System
status: active
tags:
  - System
  - Prompts
---

# Copy-Paste Prompts for CFA Chapter Notes

Open this note in Obsidian and click the Copy button on any prompt block below.

---

## 1. Go-To Prompt: One PDF at a Time (New Chapter OR Continuation)

Use this whenever you drop a single PDF (`Lecture 1`, then `Lecture 2`, then `Lecture 3`, one by one):

```markdown
Use chapter-notes with @GEMINI.md on this lecture PDF:
- Subject & Chapter: <e.g., Fixed Income — Ch 2: Bond Markets>
- New Lecture PDF: <drag PDF into chat OR @00_Inbox/slides/filename.pdf>
- Curriculum Reference: matching Reading in @00_Inbox/curriculum/schweser/

Rules:
1. Check if a Master Chapter Note already exists in @02_Subjects/ for this chapter.
2. If YES -> read the existing Master Note, Cheat Sheet, and linked 03_Concepts/ guides first, skip repeated recaps from earlier lectures, and merge only new concepts, completed examples, and 760px SVGs cleanly in place.
3. If NO -> create one Master Chapter Note, one 1-Page Cheat Sheet, deep 03_Concepts/ guides, 760px SVGs, and link it in @01_MOC/CFA-Level-1-Roadmap.md.
4. Keep anti-textbook formatting (headings-only bold, <=3 consecutive bullets, short tables, collapsible worked examples).
5. Run the Coverage Auditor subagent across all slides covered so far + Schweser, verify every SVG with render_svg PNG check, and reload Obsidian.
```

---

## 2. Full-Chapter Folder Prompt (All Lecture PDFs at Once)

Use this when you already placed `Lecture 1..N` inside one folder under `00_Inbox/slides/`:

```markdown
Use chapter-notes with @GEMINI.md on @00_Inbox/slides/<chapter_folder>/ paired with the matching Reading in @00_Inbox/curriculum/schweser/:
- Subject & Chapter: <e.g., Fixed Income — Ch 3: Bond Valuation>

Synthesize all lectures into ONE deduplicated Master Chapter Note, one 1-Page Cheat Sheet, deep 03_Concepts/ guides, and 760px SVGs. Follow all anti-textbook rules (headings-only bold, <=3 consecutive bullets, short tables, collapsible worked examples). Run parallel extraction if large, run the Coverage Auditor subagent and render_svg PNG check, update @01_MOC/CFA-Level-1-Roadmap.md, and reload Obsidian.
```

---

## 3. Targeted Study Prompts (After Chapter Notes Are Ready)

### Deepen One Concept With Schweser + Calculator Steps

```markdown
Update @03_Concepts/<Concept>.md using @00_Inbox/curriculum/schweser/. Add missing exam edge cases, collapsible worked examples, and BA II Plus keystrokes while keeping headings-only bold and compact tables. Run Coverage Auditor on this concept.
```

### Quiz & Interactive Practice (`10` Exam-Style MCQs)

```markdown
Test me with 10 CFA Level-1 style MCQs (with calculation traps and step-by-step solutions) based on @02_Subjects/<Subject>/<Chapter-Note>.md and linked @03_Concepts/ notes. Do not show answers until I reply.
```

### Interactive Formula Simulator (`generative_ui`)

```markdown
Build an interactive HTML simulator for the formulas and graphs in @02_Subjects/<Subject>/<Chapter-Note>.md so I can adjust inputs live and see intuition + numbers update.
```

---

## Quick Checklist Before You Hit Send

1. Make sure Antigravity is opened on Project `/Users/Danger_Zone/Documents/cfa-level1-vault`.
2. Either drag-and-drop the PDF straight into chat, or put it in `00_Inbox/slides/` and tag it with `@`.
3. When you finish a chapter's PDFs, delete the processed slide PDFs from `00_Inbox/slides/` (or move them out) so the inbox stays clean.
