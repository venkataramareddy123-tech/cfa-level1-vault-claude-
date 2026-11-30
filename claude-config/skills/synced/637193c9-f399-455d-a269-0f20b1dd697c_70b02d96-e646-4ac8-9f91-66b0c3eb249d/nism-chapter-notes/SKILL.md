---
name: "nism-chapter-notes"
description: "Turn a NISM exam PDF chapter into concise, visual, skimmable notes with diagrams, then audit that every subsection is covered."
---

# NISM chapter notes

Use when the user uploads a NISM (or similar exam) PDF and asks for chapter notes to study from.

## What the user wants
- Notes so short and visual that skimming them replaces reading the chapter, with NO subsection or exam-relevant fact missing.
- Diagrams and illustrations over prose. Short lines, tables, no long paragraphs.
- One chapter at a time; the user says "next" for the following chapter.
- Easy to read, never cramped. The user complained that dense bullet blocks were hard to read, so layout matters as much as coverage.

## Readability rules (apply to every section)
- One idea per bullet, at most two short lines. Split anything longer into separate bullets or a small table.
- At most 5 bullets in a row; then add a table, diagram or heading instead of a longer list.
- Blank space: a one-sentence lead under each heading, then the content. Use small `###` sub-headings to break a long subsection into named chunks.
- Bold only the term being defined or the one number to remember, not whole phrases.
- Important points and rules go in their own block quote, one per point, starting with a bold label, for example `> **Remember:** futures are exchange traded forwards.`
- Every formula goes in its own display block (a ```latex code block with bare TeX), followed by one line saying what each symbol means and a one-line worked example with the final number. Never bury a formula inside a sentence or bullet.
- Worked examples get their own small table of inputs and a line with the answer, not a paragraph of numbers.
- Prefer a table or diagram for any list of 3 or more parallel items (types, risks, steps).
- In diagrams keep to at most 4 short lines per box and put long detail in the text below, not in the box.

## Workflow per chapter
1. Extract text: `pdftotext -layout <pdf> full.txt`. Find the chapter by its heading and the next chapter's heading; read the whole range with Read.
2. Check the chapter's pages for images (`pdfimages -list -f A -l B`) so no image-only content is missed.
3. Create ONE doc per chapter (Claude Docs), titled `NISM <series> - Chapter N: <name> (Concise Notes)`, with a pending block per subsection (use the chapter's own numbering, include every subsection in the PDF's table of contents, e.g. a late 2.7).
4. Fill one section per call, following the readability rules above. Draw diagrams as widgets (flows, comparisons, timelines, hub diagrams); use short tables for lists of items; keep each line under about 50 characters in a 344 px box.
5. Always keep: worked examples with their final numbers, formulas, dates, counts, named regulations, and the chapter's sample questions with answers (as a cheat sheet at the end).
6. Look at the densest diagrams with a widget screenshot read before finishing.
7. Audit: compare the source text against the finished notes point by point, patch every gap with small inserts, then tell the user what was patched. Do not claim full coverage without this audit.
8. Readability check: read the finished doc once as the student would. Any block that looks crowded gets split, any formula or key rule that sits inside text gets pulled out into its own block.

## Output formats
- Default: the Docs doc with widget diagrams (the user exports it to PDF).
- If asked for Obsidian: one Markdown file with Mermaid code blocks, tables and callouts, sent as a file.

## Replies
- One or two lines: the doc link, what was audited or patched, and the next chapter weighting. Never paste the notes into chat.