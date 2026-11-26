# Obsidian Chapter Note Templates

---

## Template A: Master Chapter Visual Note (`02_Subjects/<Subject>/<CODE>-<Chapter-Title>.md`)
*(Strictly Lecture PDF content + clean `[[wikilinks]]`; keep untaught textbook/calculator bloat in `03_Concepts/`.)*

````markdown
---
topic: <Chapter Title>
subject: <Subject Name>
chapter: <Chapter / Lecture Coverage>
sources:
  - <Slide PDF 1>
  - <Slide PDF 2>
status: in-progress | complete
los_verified: false
curriculum_ref: <Optional Textbook / Edition & Readings>
tags:
  - study-note
  - <subject-slug>
---

# <CODE>: <Chapter Title>

> [!info] Source & Exam Context
> - Covered: Lecture slides covered (`Slides 1–N`).
> - Exam Context / Reference Link (if present in slides).

![[_assets/diagrams/<chapter_slug>/overview.svg|760]]

---

## 1. <Logical Concept Block>

1 crisp intro sentence (max 15 words).

| Concept | Rule (<= 8 words) | Exam Key (<= 8 words) |
| :--- | :--- | :--- |

> [!example]- Worked Example (`<Slide Ref>`)
> Compact table or short 1-line steps.

Deep guide: [[<Concept-Name>]]

---

## Supplementary Curriculum Guides & Next Steps
- 1-Page Revision Sheet: [[<CODE>-Cheat-Sheet]] · Roadmap: [[CFA-Level-1-Roadmap]]
- Extra Curriculum Deep Guides *(not covered in lecture slides)*: [[<Extra-Concept>]]
````

---

## Template B: 1-Page Chapter Cheat Sheet (`02_Subjects/<Subject>/<CODE>-Cheat-Sheet.md`)
*(Strictly aligned to that chapter's taught lecture material + links to `03_Concepts/`.)*

````markdown
---
topic: <Chapter Title> Cheat Sheet
subject: <Subject Name>
chapter: <Chapter / Lecture Coverage>
status: active
los_verified: false
curriculum_ref: <Optional Textbook / Edition & Readings>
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
- Full Guide: [[<CODE>-<Chapter-Title>]] · Deep Guides: [[<Concept-Name>]] · Roadmap: [[CFA-Level-1-Roadmap]]
````

---

## Template C: Deep Concept Study Guide (`03_Concepts/<Concept-Name>.md`)
*(Holds deeper Schweser/curriculum explanations, extra edge cases, financial-calculator workflows, and deduplicated curriculum quizzes.)*

````markdown
---
topic: <Concept Name>
subject: <Primary Subject>
status: active
los_verified: false
curriculum_ref: <Textbook / Edition, Reading & Pages>
sources:
  - <Curriculum Reading & Pages>
  - <Matching Lecture Slides (if taught)>
tags:
  - concept
  - <subject-slug>
---

# <Concept Name>

> [!abstract] Core Idea
> 1–2 crisp plain-English sentences.

![[_assets/diagrams/<chapter_slug>/<diagram>.svg|760]]

---

## 1. Mechanics & Core Table (`<Curriculum Ref>`)

| Term / Rule | How It Works (<= 8 words) | Exam Key (<= 8 words) |
| :--- | :--- | :--- |

---

## 2. Worked Examples & Calculator Workflows

> [!example]- Example 1: <Standard Scenario>
> Clean steps / calculator keystrokes.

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
- [[<CODE>-<Chapter-Title>]] · [[<CODE>-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
````
