# When blocked (403/429, empty page, challenge, layout change)

Escalate in order; log what each attempt returned.
1. **Diagnose**: status, response body, headers. 429 → slow down + honor `Retry-After`. Empty body → data is loaded by JS/API (recon step 3).
2. **Session realism**: one `requests.Session`, full browser headers (UA, Accept, Accept-Language, Referer), visit homepage first for cookies, keep-alive.
3. **Hidden API / embedded JSON** instead of the HTML page.
4. **Real browser**: Playwright Chromium, `headless=False` if headless is rejected; realistic viewport; wait for network idle.
5. **User's session**: user logs in/solves any check by hand in Chrome; use Claude in Chrome, or export cookies once (`save_cookies`) and reuse (`load_cookies`).
6. **Slow + cache**: 3-10 s delays, small batches, resume (checkpoint), run off-peak.
7. **Alternate source**: official API, bulk download, filings/PDF, RSS, exchange archives, Google cache/Wayback, another site with same data.
8. **Stop**: partial data + what's missing + draft heads-up. After 3 materially different attempts, report; don't loop.

Not used: fingerprint spoofing, proxy/IP rotation to evade bans, CAPTCHA solving, credential stuffing. If a CAPTCHA appears, ask the user to solve it in their own browser session.
