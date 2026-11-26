---
topic: Fixed-Income Cash Flows and Types Cheat Sheet
subject: Fixed Income
chapter: Lecture 02 (Ch 2)
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - cheat-sheet
  - fixed-income
---

# FI-02 1-Page Cheat Sheet: Cash Flows & Types

## Core Formulas & Conversions

| Metric | Formula / Rule | Watch Out For |
| :--- | :--- | :--- |
| Amortizing Split | $\text{Int}_t = r \times \text{Bal}_{t-1}$ | $\text{Prin}_t = \text{PMT} - \text{Int}_t$ |
| Balloon Payment | Regular `PMT` + unpaid `FV` | Partial amortizing hits `$0` after balloon |
| FRN Coupon Rate | $\text{MRR} + \text{Credit Spread}$ | Divide annual rate by frequency (`÷ 4` Qtr) |
| Basis Points (bps) | `1 bp = 0.01%` | `75 bps = 0.75%` · `100 bps = 1%` |

---

## Principal & Sinking Fund Rules

| Structure / Scenario | Key Rule | Cash Flow Impact |
| :--- | :--- | :--- |
| Bullet Structure | Interest-only coupons until maturity | `100%` principal paid at maturity (`$1,050`) |
| Fully Amortizing | Constant `PMT` (Int $\downarrow$, Prin $\uparrow$) | Closing principal reaches `$0` (`$230.97`) |
| Partially Amortizing | Regular `PMT` (`$194.78`) + final balloon | Year `5` adds `$200` (`$394.78`) |
| Sinking Fund (`$300M`) | Retires `$20M/yr` from Yr `6` | Cuts credit risk, adds reinvestment risk |

---

## Waterfall & Variable Coupon Rules

| Structure / Scenario | Key Rule | Investor / Issuer Impact |
| :--- | :--- | :--- |
| Waterfall Tranches | Principal paid Senior $\to$ Mezz $\to$ Junior | Interest can still pay all tranches |
| Step-Up Coupon Bond | Preset coupon jumps (`4% → 5% → 6%`) | Offers rising income over time |
| Leveraged Loan Trigger | Spread rises if leverage breaches limit | `MRR + 2.5%` → `3.0%` (`Debt/EBITDA > 3`) |
| Credit-Linked Bond | Coupon rises on downgrade | Protects yield, increases borrower distress |

---

## Top Lecture Exam Traps

> [!warning] Trap 1: Waterfall Interest vs. Principal
> Junior tranches must wait for Senior principal to finish, but interest payments can still be distributed across all tranches simultaneously.

> [!warning] Trap 2: Sinking Fund Reinvestment Risk
> While periodic retirements cut default pressure at maturity, early random redemptions force investors to reinvest at lower prevailing rates (`8% → 5%`).

> [!warning] Trap 3: Annual vs. Periodic FRN Coupons
> Adding MRR (`2.30%`) plus credit spread (`0.75%`) gives an annualized rate (`3.05%`) — divide by `4` before multiplying by par for quarterly cash.

---

## Active-Recall Practice

> [!question]- Q1: Over the life of a fully amortizing fixed-rate loan, each constant payment contains:
> - A. Rising interest and falling principal
> - B. Falling interest and rising principal
> - C. Constant interest and rising principal
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — Shrinking principal cuts each period's interest, shifting more of the constant payment toward principal.

> [!question]- Q2: An investor holds an `8%` sinking-fund bond called early when market yields fall to `5%`. This illustrates:
> - A. Reinvestment risk
> - B. Balloon risk
> - C. Conversion risk
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A — Returning principal early forces the investor to reinvest at lower `5%` rates instead of `8%`.

> [!question]- Q3: An FRN pays quarterly on `2.30%` MRR plus `75 bps`. On `$1,000` par, one quarterly coupon is closest to:
> - A. `$30.50`
> - B. `$7.625`
> - C. `$5.75`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — `(2.30% + 0.75%) / 4 = 0.7625%` $\times \$1,000 = \$7.625$.

> [!question]- Q4: In an ABS waterfall, which statement about principal and interest flows is most accurate?
> - A. Junior tranches receive principal first
> - B. Interest cannot pay Junior tranches before Senior principal finishes
> - C. Principal flows Senior first while interest can pay all tranches
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Principal retires Senior sequentially before Mezzanine/Junior, whereas interest can pay simultaneously.

> [!question]- Q5: A leveraged loan pays `MRR + 2.5%`, jumping to `MRR + 3.0%` if `Debt/EBITDA > 3`. This is a:
> - A. Step-up preset schedule
> - B. Credit-linked leverage trigger
> - C. Bullet principal covenant
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — The coupon margin steps up automatically when a credit leverage threshold is breached.

---

## Links
- Chapter Note: [[FI-02-Cash-Flows-and-Types]] · Previous: [[FI-01-Cheat-Sheet]] · Roadmap: [[CFA-Level-1-Roadmap]]
- Deep Guides: [[Amortizing-and-Sinking-Fund-Bonds]] · [[Securitization-and-Credit-Enhancement]] · [[Floating-Rate-Notes]]
- Extra Schweser & Traps: [[Variable-and-Contingent-Coupons]] · [[Fixed-Income-Issuers-and-Credit]]
