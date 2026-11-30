---
name: simple-script
description: Write small, plain scripts the user can read and verify line by line (scraping, data conversion, file export). Use when the user asks for a script that gets or converts data, or says "keep it simple", "simple script", "no extras", "I want to verify the code".
---

# simple-script

The user must be able to read the whole script and check it. Do exactly what was asked. Nothing else.

## Rules
1. **One file, `scrape.py` (or a plain name), top to bottom.** No helper modules, no copied utility files, no classes, no async, no decorators.
2. **Only what was asked.** No caching, retries, logging, CLI args, config, checkpoints, resume, progress bars, type hints, docstring essays, or "might be useful later" code. If it's not needed for the requested output, delete it.
3. **Plain Python.** One statement per line. Plain variable names. No one-liner tricks, nested comprehensions, lambdas, or tuple-unpack reordering. Prefer a loop to cleverness.
4. **Fewest libraries.** `requests` + `BeautifulSoup` for HTML, `python-docx` / `openpyxl` / `csv` for output. A browser (Playwright) only when the data truly isn't in the HTML or an API, and say why.
5. **Header comment, 2 lines:** what it does, how to run it. Other comments only for non-obvious reasons.
6. **Target length 20-40 lines.** If it grows past that, stop and ask the user what to cut. Don't refactor into functions to hide length.
7. **Polite by default:** one `time.sleep(1-2)` between requests, a normal User-Agent. Nothing more.
8. **Never invent data.** Missing values stay blank and get reported.

## Process
1. **Inspect first.** Look at the real page/source (curl or browser) and find where the data lives. Say in one line which method works (static HTML, JSON, API).
2. **Write the script.** Follow the rules above.
3. **Run it and check the result.** Row count vs the source, no empty required fields, no duplicates, spot-check 3 rows against the live page (first, middle, last).
4. **Hand over with a short verify guide.** Format below.

## Hand-over format (keep short)
- File path of the script and of the output.
- **How to verify**, numbered, e.g.:
  1. Line N picks the table `tbody#...`. Open DevTools and confirm.
  2. Lines N-M map each column to a cell index. Compare with the page.
  3. Run it, open the output, compare 3 rows with the website.
- Row count, what is blank, and anything odd. 2-4 lines.

## Never
- Add features the user didn't ask for, then mention them as extras.
- Leave leftover files (`helpers.py`, `.cache`, test outputs) in the project folder.
- Rewrite working code to be "nicer". Change only what is needed.
- Send, post, or share anything.
