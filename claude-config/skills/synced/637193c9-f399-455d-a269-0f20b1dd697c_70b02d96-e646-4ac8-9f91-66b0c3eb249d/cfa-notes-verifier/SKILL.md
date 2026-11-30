---
name: "cfa-notes-verifier"
description: "Independently verify CFA lecture revision notes against the original slide PDF: coverage, numbers, handwriting, recomputed maths. Use right after cfa-lecture-revision-notes builds notes, or whenever the user asks to check notes for missed points or errors."
---

# CFA notes verifier

The user revises from the notes instead of the slides, so a missed point or a wrong number goes straight into their exam prep unnoticed. The run that wrote the notes tends to confirm its own reading, so this check works from the slides, not from the author's memory of them.

## Inputs
- The slide PDF (image-only slides are normal) and the finished notes (artifact or file).

## Principle
Check notes against slides, in both directions. Start from the slide images and ask "is this in the notes, and correctly?". Then start from the notes and ask "is this on a slide?". A citation chip like S28-S30 proves nothing: ranges hide gaps. In the first test, the citation check passed while a content-level re-look still found board work missing.

## Steps
1. **Rebuild the slide inventory fresh.** Rasterize the PDF (`pdftoppm -r 100`), read every content slide at full size, and for each slide list every printed item and every handwritten item (numbers, formulas, arrows, mnemonics, circled results). Do this before opening the notes, so the notes do not steer what you see.
2. **Coverage, slide by slide.** For each item in the inventory, find it in the notes. Record: present and correct / present but wrong / missing. Promo slides (DPP and WhatsApp instructions, thank-you, empty Homework or Summary headers) should be skipped, and the coverage map should say so.
3. **Numbers.** Compare every figure, table cell, formula and unit in the notes with the slide image. Zoom to 200 dpi (`pdftoppm -r 200 -f N -l N -x X -y Y -W W -H H`) for doubtful handwriting. Remember the teacher may write "%" as "1.".
4. **Maths.** Recompute every worked example and table in Python. If the slide and the recomputation differ, the notes must show the slide's value, the recomputed value, and a visible flag. They must not silently correct the slide or silently copy the error.
5. **Handwriting.** Every pen annotation that carries content must appear, labelled as the teacher's note. Emphasis-only circles and underlines are shown as highlights. Nothing unreadable may be guessed: it should be marked unclear and listed for the user.
6. **Reverse check.** Scan the notes for claims, numbers or examples that are on no slide (invented context, wrong attributions, numbers from memory). Remove or flag them.
7. **Render check.** Screenshot the page once (headless Chrome): look for clipped labels, overflow and crowded blocks, and confirm diagrams match their slides.

## Fixing
Fix what is clearly wrong or missing (add the missing note, correct the number, repair the diagram) and republish. For anything uncertain, add a flag block instead of choosing a reading. Do not rewrite sections that passed.

## Report
Reply in a few lines: slides checked, items found missing or wrong and fixed, items still flagged for the user to confirm in the lecture video, and a plain statement of what this check cannot guarantee (messy handwriting can be misread twice in the same way). Never claim a perfect pass.