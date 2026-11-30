# Patterns

**Pagination**: prefer API params (`page`, `offset`, `limit`, date range) and loop until empty/short page. Else follow "next" link until gone. Stop on repeated page (dedupe by key). Check total vs `len(rows)`.
**Infinite scroll**: first look for the API it calls (recon 3). Else `scroll_all(page)`; stops when height and item count stop growing.
**Load-more buttons / tabs / dropdown filters**: click, `wait_for_response` or selector; loop per option; tag each row with the option.
**Date ranges**: split into chunks (month/week) if the site caps rows; concat and dedupe.
**Bulk / many URLs**: `for_each(urls, fn, ckpt)` in helpers: throttled, resumable via JSONL checkpoint, failures logged and retried at the end. Parallelism only if asked or >500 URLs: small thread pool (3-5) with the same throttle; never hammer.
**Resume**: rerun skips URLs already in checkpoint.
**Messy data**: strip whitespace/commas/currency, parse to numbers/dates, drop summary/total rows, keep a raw column if unsure.
**Change detection**: assert expected column headers; fail loudly if the layout changed.
