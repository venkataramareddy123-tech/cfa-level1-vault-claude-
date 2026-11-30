# Recon ladder (stop at first that gives complete data)

1. **Static HTML**: `get(url)`; is the data in the source? Parse with BeautifulSoup/lxml. Tables: `pandas.read_html` if installed.
2. **Embedded JSON**: search source for `data-jsondata`, `__NEXT_DATA__`, `__INITIAL_STATE__`, `application/ld+json`, `window.xyz = {`. `embedded_json(html)` in helpers finds them.
3. **Hidden API**: open the page in Playwright or Chrome with network capture (`page.on("response")`, or the Chrome extension's `read_network_requests`); filter XHR/fetch returning JSON. Replay with `get()`; copy needed headers (Referer, X-Requested-With, tokens) and params. Often exposes page size/date params that beat clicking through pages. Check also: `/api/`, GraphQL POST, CSV/Excel "download" buttons, RSS, sitemap.
4. **Playwright**: only for JS-rendered or interactive pages. `wait_for_selector` on the data, not fixed sleeps. Block images/fonts for speed. Use `scroll_all()` for lazy lists. Iframes: `page.frame_locator`. Shadow DOM: Playwright pierces by default.
5. **User's own Chrome** (Claude in Chrome tools): for pages behind their login or heavy interaction; read page text/network from their real session.
6. **Files**: PDFs → `pdfplumber`/pdf skill (OCR only if scanned); Excel/CSV downloads → fetch directly.

Dates/tables to know: Indian market sites often use dd-mmm-yyyy, lakh/crore, Rs/% in cells: clean with a parse function and check units. NSE/BSE: prefer official bulk/archive CSV downloads over page scraping; NSE API needs a prior homepage visit for cookies (use one `Session`).
