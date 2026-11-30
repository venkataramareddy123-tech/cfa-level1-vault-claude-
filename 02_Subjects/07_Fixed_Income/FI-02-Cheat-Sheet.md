---
topic: Fixed-Income Cash Flows and Types Cheat Sheet
subject: Fixed Income
chapter: Lecture 02 + Lecture 03 (Ch 2)
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - cheat-sheet
  - fixed-income
---

# FI-02 1-Page Cheat Sheet: Cash Flows & Types

## Core Formulas & Valuation Rules

| Metric | Formula / Rule | Watch Out For |
| :--- | :--- | :--- |
| Amortizing Split | $\text{Int}_t = r \times \text{Bal}_{t-1}$ | $\text{Prin}_t = \text{PMT} - \text{Int}_t$ (`Int ↓`, `Prin ↑`) |
| FRN Coupon Rate | $\text{MRR} + \text{Credit Spread}$ | Divide annual rate by frequency (`÷ 4` Qtr) |
| Putable Value | $\text{Straight} + \text{Put Option}$ | Higher price (`$1,050`), lower yield (`6%`) |
| Conversion Ratio | $\dfrac{\text{Par Value}}{\text{Conversion Price}}$ | `$1,000 / $40 = 25` shares (`25 to 1`) |
| Conversion Value | $\text{Conversion Ratio} \times \text{Share Price}$ | `25 × $50 = $1,250` vs. keeping bond |

---

## Principal, Coupons & Indexation Rules

| Structure / Bond | Key Rule | Cash Flow / Price Impact |
| :--- | :--- | :--- |
| Bullet vs. Amortizing | Bullet lumps par · Amortizing shrinks balance | Partial ends in balloon (`$200` → `$394.78`) |
| Sinking Fund & Waterfall | Periodic retirement · Senior paid principal first | Early call adds reinvestment risk (`8% → 5%`) |
| Step-Up & Credit-Linked | Preset rate jumps · Downgrade raises coupon | Leverage trigger: `Debt/EBITDA > 3` (`+50 bps`) |
| PIK, Green & Deferred | PIK adds principal · Deferred starts after build | Green target miss raises coupon (`CO2`) |
| Interest vs. Capital TIPS | Interest adjusts rate · Capital adjusts par | Only Capital TIPS protects par (`MIN $1,000`) |

---

## Embedded Options, Markets & Tax Rules

| Topic | Key Rule | Exam / Market Impact |
| :--- | :--- | :--- |
| Zero-Coupon Bond | `$0` interim coupons, trades below par | Zero reinvestment risk (`$800 → $1,000`) |
| Callable vs. Putable | Issuer calls (`R ↓`) · Holder puts (`R ↑`) | Call caps price (`$1,020`) · Put floors (`$980`) |
| Warrants & CoCos | Warrant = share buy right (`$10` gain) | CoCo auto-converts bank debt when equity falls |
| Global Market Types | Domestic, Foreign, Eurobond, Global | Eurobond = outside currency jurisdiction |
| Bearer, Sukuk & Tax | Bearer unrecorded · Sukuk Sharia rent | US Munis exempt · `$50` prem cuts coupon tax |

---

## Top Lecture Exam Traps

> [!warning] Trap 1: Interest-Indexed vs. Capital-Indexed Bonds
> Interest-indexed bonds adjust the coupon rate (`5% → 5.5%`) and leave principal unprotected at `$1,000`, whereas Capital-indexed bonds (TIPS) adjust par (`$1,050 × 5% = $52.50`).

> [!warning] Trap 2: Eurobond Currency Myth
> A Eurobond (`Chinese firm issuing JPY in UK = Euroyen`) does NOT require euros or Europe — it simply issues outside the currency's home jurisdiction with less regulation.

> [!warning] Trap 3: Waterfall Interest vs. Callable Price Ceiling
> In ABS waterfalls, interest can pay all tranches while Senior gets principal first. In callable bonds, the call price (`$1,020`) caps market value once call protection (`5y`) ends.

---

## Active-Recall Practice

> [!question]- Q1: Over the life of a fully amortizing fixed-rate loan, each constant payment contains:
> - A. Rising interest and falling principal
> - B. Falling interest and rising principal
> - C. Constant interest and rising principal
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — Shrinking principal cuts each period's interest, shifting more of the constant payment toward principal.

> [!question]- Q2: A `$1,000` par PIK bond with a `10%` annual coupon ends Year `1` with an outstanding principal of:
> - A. `$1,000`
> - B. `$1,050`
> - C. `$1,100`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Rather than paying `$100` cash interest, the issuer adds `$100` to principal (`$1,100`).

> [!question]- Q3: Which bond has a lower price and higher yield than an identical straight bond?
> - A. Putable bond
> - B. Convertible bond
> - C. Callable bond
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Call options benefit the issuer (`950` at `8%` vs. straight `1,000` at `7%`), demanding a yield premium.

> [!question]- Q4: A `$1,000` convertible bond has a `$40` conversion price while stock trades at `$50`. Conversion value is:
> - A. `$800`
> - B. `$1,000`
> - C. `$1,250`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Conversion ratio = `$1,000 / $40 = 25` shares, so `25 × $50 = $1,250`.

> [!question]- Q5: A Chinese company issues Japanese yen bonds in the UK. These bonds are best described as:
> - A. Foreign bonds
> - B. Euroyen bonds
> - C. Domestic bonds
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — Issued outside Japan's jurisdiction in yen, making them Euroyen Eurobonds.

---

## Links
- Chapter Note: [[FI-02-Cash-Flows-and-Types]] · Previous: [[FI-01-Cheat-Sheet]] · Next: [[FI-03-Cheat-Sheet]] · Roadmap: [[CFA-Level-1-Roadmap]]
- Deep Guides: [[Amortizing-and-Sinking-Fund-Bonds]] · [[Zero-Coupon-Bonds]] · [[Contingency-Provisions]] · [[Variable-and-Contingent-Coupons]] · [[Bond-Markets-and-Taxation]] · [[Securitization-and-Credit-Enhancement]]
