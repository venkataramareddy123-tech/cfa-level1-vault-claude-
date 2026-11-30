# Shared scraping helpers. Copy next to scrape.py. Needs requests (+ playwright for browser bits).
import hashlib, json, os, re, time, html as _html
import requests

UA = ("Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/124.0 Safari/537.36")
HEADERS = {"User-Agent": UA, "Accept": "text/html,application/json,*/*;q=0.8",
           "Accept-Language": "en-US,en;q=0.9"}
S = requests.Session(); S.headers.update(HEADERS)
_last = [0.0]

def get(url, params=None, delay=1.5, tries=4, cache=".cache", as_json=False, **kw):
    """Polite GET: throttle, retry with backoff (honors Retry-After), disk cache."""
    key = os.path.join(cache, hashlib.md5(f"{url}{params}{kw.get('data')}".encode()).hexdigest()) if cache else None
    if key and os.path.exists(key):
        t = open(key, encoding="utf-8").read(); return json.loads(t) if as_json else t
    for i in range(tries):
        time.sleep(max(0, delay - (time.time() - _last[0]))); _last[0] = time.time()
        try:
            r = S.request(kw.pop("method", "GET"), url, params=params, timeout=30, **kw)
            if r.status_code in (429, 503):
                time.sleep(float(r.headers.get("Retry-After", 5 * 2 ** i))); continue
            r.raise_for_status()
            if key: os.makedirs(cache, exist_ok=True); open(key, "w", encoding="utf-8").write(r.text)
            return r.json() if as_json else r.text
        except requests.RequestException as e:
            if i == tries - 1: raise
            time.sleep(2 ** i)

def embedded_json(html, start_at=None):
    """Find JSON in data-jsondata attrs, <script type=json>, __NEXT_DATA__, window.X = {...}.
    start_at="some-table-id" starts at the element id="some-table-id" (picks one table on a page)."""
    if start_at:
        html = html[html.index(f'id="{start_at}"'):]
    out = []
    for m in re.finditer(r'data-json\w*="([^"]+)"', html):
        try: out.append(json.loads(_html.unescape(m.group(1))))
        except ValueError: pass
    for m in re.finditer(r'<script[^>]*(?:application/(?:ld\+)?json|id="__NEXT_DATA__")[^>]*>(.*?)</script>', html, re.S):
        try: out.append(json.loads(m.group(1)))
        except ValueError: pass
    for m in re.finditer(r'window\.\w+\s*=\s*(\{.*?\});\s*(?:</script>|window\.)', html, re.S):
        try: out.append(json.loads(m.group(1)))
        except ValueError: pass
    return out

def paginate(fetch_page, key=None, max_pages=1000):
    """fetch_page(n) -> list of rows ([] at end). Stops on empty or repeated page; dedupes by key(row)."""
    seen, rows, prev = set(), [], None
    for n in range(1, max_pages + 1):
        page = fetch_page(n)
        sig = json.dumps(page, sort_keys=True, default=str)
        if not page or sig == prev: break
        prev = sig
        for r in page:
            k = key(r) if key else json.dumps(r, sort_keys=True, default=str)
            if k not in seen: seen.add(k); rows.append(r)
    return rows

def for_each(items, fn, ckpt="checkpoint.jsonl", delay=1.5):
    """Run fn(item)->dict over items; resumable via JSONL; failures retried once at the end."""
    done = {}
    if os.path.exists(ckpt):
        for l in open(ckpt, encoding="utf-8"):
            d = json.loads(l); done[d["_item"]] = d
    failed = []
    for rnd in (1, 2):
        for it in (items if rnd == 1 else failed):
            if str(it) in done: continue
            try:
                d = {"_item": str(it), **fn(it)}
                open(ckpt, "a", encoding="utf-8").write(json.dumps(d, default=str) + "\n"); done[str(it)] = d
            except Exception as e:
                if rnd == 1: failed.append(it)
                else: print("FAILED", it, e)
            time.sleep(delay)
        if rnd == 1 and not failed: break
    return list(done.values())

def scroll_all(page, item_selector, pause=1500, max_rounds=200):
    """Scroll until neither page height nor item count grows (Playwright sync page)."""
    last = (0, 0)
    for _ in range(max_rounds):
        page.mouse.wheel(0, 20000); page.wait_for_timeout(pause)
        cur = (page.evaluate("document.body.scrollHeight"), page.locator(item_selector).count())
        if cur == last: break
        last = cur
    return last[1]

def capture_json(page, url_part=""):
    """Collect JSON responses whose URL contains url_part. Call before page.goto; read the returned list after."""
    got = []
    def on(r):
        try:
            if url_part in r.url and "json" in (r.headers.get("content-type") or ""): got.append((r.url, r.json()))
        except Exception: pass
    page.on("response", on); return got

def save_cookies(context, path="cookies.json"): json.dump(context.cookies(), open(path, "w"))
def load_cookies(context, path="cookies.json"): context.add_cookies(json.load(open(path)))

def num(s):
    """'1,234.5', '(12.3)', '-', 'Rs 5 Cr', '12%' -> float or None."""
    if s is None: return None
    t = str(s).strip().replace(",", "")
    neg = t.startswith("(") and t.endswith(")")
    m = re.search(r"-?\d+(?:\.\d+)?", t)
    if not m: return None
    v = float(m.group()); return -abs(v) if neg else v

# ---- Export: one call each, formatting lives here so scrape.py stays tiny ----
def write_csv(rows, path):
    """rows = list of dicts with the same keys."""
    import csv
    with open(path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)

def write_xlsx(rows, path):
    from openpyxl import Workbook
    wb = Workbook(); ws = wb.active
    ws.append(list(rows[0]))
    for r in rows: ws.append(list(r.values()))
    for col in ws.columns: ws.column_dimensions[col[0].column_letter].width = 16
    wb.save(path)

def write_docx_table(rows, path, title="", note=""):
    from docx import Document
    from docx.shared import Pt
    doc = Document(); doc.styles["Normal"].font.size = Pt(9)
    if title: doc.add_heading(title, 1)
    if note: doc.add_paragraph(note)
    t = doc.add_table(rows=1, cols=len(rows[0])); t.style = "Light Grid Accent 1"
    for c, h in zip(t.rows[0].cells, rows[0]): c.text = str(h)
    for r in rows:
        for c, v in zip(t.add_row().cells, r.values()): c.text = f"{v:,.2f}" if isinstance(v, float) else str(v)
    doc.save(path)
