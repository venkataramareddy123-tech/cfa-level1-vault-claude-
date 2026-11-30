---
name: scrape
description: Full office data-request workflow. Turn a pasted request into a brief, scrape it (any site: static, JS, paginated, scrolling, bulk, blocked), verify, export, and draft a reply. Use for /scrape or when the user pastes a data request.
---

# /scrape

Goal: correct output, on time. Script stays short and readable; the user checks it. Run autonomously except at the two gates.

## 1. Brief (max 6 lines)
Data wanted (exact fields) · Source · Scope (filters, dates, limits) · Deadline · **Output format (ALWAYS ask; CSV, Excel, Word/PDF, chart/slides, other)** · Assumptions.
One AskUserQuestion, only for things that change the output.
**GATE 1:** show brief + format question; continue when answered.

## 2. Recon: cheapest tool that works
Follow `recon.md` (static HTML, embedded JSON, hidden API, Playwright, user's own browser). Record which one worked and why.

## 3. Script
**Top rule: the script must be easy for the user to read. Scrape what was asked and nothing else. No extra features, no cleverness.**
Folder `./<project>/` with `scrape.py` and a copy of `~/.claude/skills/scrape/helpers.py`. Always the same shape, ~15-30 lines:
```
fetch()  -> raw page/JSON        (use helpers.get)
parse(raw) -> list of dicts      (named keys, e.g. {"date":..., "fii_net":...})
write_csv / write_xlsx / write_docx_table(rows, path)   (from helpers)
```
Style: one statement per line, plain names, no one-liner tricks, no tuple-unpack reordering, no classes/async. Header comment: what it does + how to run. Comments only for non-obvious reasons. Simplest tool first (requests/embedded JSON before Playwright; a browser needs a reason). Hard jobs (pagination, scroll, bulk, resume) use helpers, adding a few lines, not a rewrite. If unsure how to keep it simple, ask the user.

## 4. Verify
- Row count matches the page ("showing N", last page number, totals).
- No empty/None in required fields, no duplicates, numbers/dates parsed, units right.
- Spot-check 3 rows against the live page. Compare edges (first/last page).
- Bulk: log failed URLs; retry; report any that stay failed.
Fix and rerun until clean.

## 5. Blocked
Follow `blocked.md`. Stop after 3 materially different approaches: deliver partial data, say what's missing and why, draft a heads-up for the office.

## 6. Export + hand-off
Write chosen format (csv; openpyxl; docx/pdf/pptx skills). Name: `<topic>_<YYYY-MM-DD>.<ext>`. Tidy, minimal.
**GATE 2:** give file path, 3-5 line summary (rows, columns, oddities, checks, deadline status), and a ≤3-sentence draft reply. Never send anything.

## Rules
- Short beats clever. Never invent data; missing stays blank and flagged.
- Polite rate (1-3 s between requests, cache responses), check robots/ToS notes, no scraping personal data beyond what's asked.
- No stealth/fingerprint spoofing, proxy rotation to dodge bans, or CAPTCHA solving. Logins only via the user's own session, with their say-so; never handle or store passwords.
- Keep chat replies short.
