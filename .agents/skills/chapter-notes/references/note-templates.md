# Obsidian Chapter Note Templates

---

## Template A: Master Chapter Visual Note (`<CODE>-<Chapter-Title>.md`)

````markdown
---
topic: <Chapter Title>
subject: <Subject Name>
chapter: <Chapter Number / Code>
sources:
  - <Slide PDF 1>
  - <Slide PDF 2>
  - <Schweser / Curriculum Reading>
status: complete
los_verified: true
tags:
  - study-note
  - <subject-slug>
---

# <CODE>: <Chapter Title>

> [!info]- Source & Exam Context (`los_verified: true`)
> - Covered: Merged lectures + reference reading (`LOS ...`).
> - Exam Context / Video Link (if present in slides).

![[_assets/diagrams/<chapter_slug>/overview.svg|760]]

---

## 1. <Logical Concept Block>

1 crisp intro sentence (max 15 words).

| Concept | Rule (<= 8 words) | Exam Key (<= 8 words) |
| :--- | :--- | :--- |

> [!example]- Worked Example (`<Reference>`)
> Compact table or short 1-line steps.

---

## Next Steps & Links
- 1-Page Revision Sheet: [[<CODE>-<Chapter-Title>-Cheat-Sheet]]
- Roadmap: [[CFA-Level-1-Roadmap]]
````

---

## Template B: 1-Page Chapter Cheat Sheet (`<CODE>-<Chapter-Title>-Cheat-Sheet.md`)

````markdown
---
topic: <Chapter Title> Cheat Sheet
subject: <Subject Name>
chapter: <Chapter Number / Code>
status: active
los_verified: true
tags:
  - cheat-sheet
  - <subject-slug>
---

# <CODE> 1-Page Cheat Sheet: <Chapter Title>

## Core Formulas & Conversions

| Metric | Formula | Watch Out For |
| :--- | :--- | :--- |

---

## Rapid-Scan Decision Rules

| Situation | Key Rule | Impact |
| :--- | :--- | :--- |

---

## Top Exam Traps

> [!warning] Trap 1: <Short Title>
> 1–2 crisp lines, no body bold.

---

## Active-Recall Practice

> [!question]- Q1: <Question stem>
> - A. <Option A>
> - B. <Option B>
> - C. <Option C>
>
> > [!success]- Answer & Breakdown
> > Correct Answer: X — <1-line explanation>.

---

## Links
- Full Guide: [[<CODE>-<Chapter-Title>]] · Roadmap: [[CFA-Level-1-Roadmap]]
````

---

## Template C: Deep Concept Study Guide (`03_Concepts/<Concept-Name>.md`)

````markdown
---
topic: <Concept Name>
subject: <Primary Subject>
status: active
los_verified: true
sources:
  - <Schweser Book & Reading/Pages>
tags:
  - concept
---

# <Concept Name>

> [!abstract] Core Idea
> 1–2 crisp plain-English sentences.

![[_assets/diagrams/<chapter_slug>/<diagram>.svg|760]]

---

## 1. Mechanics & Core Table (`LOS ...`)

| Term / Rule | How It Works (<= 8 words) | Exam Key (<= 8 words) |
| :--- | :--- | :--- |

---

## 2. Worked Examples (Click to Expand)

> [!example]- Example 1: <Standard Scenario>
> Clean steps / BA II Plus table.

---

## 3. Self-Check Recall

> [!question]- Q1: <Concept check question>
> - A. <Option A>
> - B. <Option B>
> - C. <Option C>
>
> > [!success]- Answer & Breakdown
> > Correct Answer: X — <1-line explanation>.

## Appears In
- [[<Chapter-Note>]] · [[CFA-Level-1-Roadmap]]
````
