---
topic: Fixed-Income Instrument Features Cheat Sheet
subject: Fixed Income
chapter: Lecture 01 + Lecture 02 (Ch 1)
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - cheat-sheet
  - fixed-income
---

# FI-01 1-Page Cheat Sheet: Instrument Features

## Core Formulas & Conversions

| Metric | Formula | Watch Out For |
| :--- | :--- | :--- |
| Current Yield | $\dfrac{\text{Annual Coupon}}{\text{Market Price}} \times 100$ | Annualize coupon first (`$25×2`, `$15×4`) |
| FRN Coupon Rate | $\text{MRR} + \text{Fixed Margin}$ | Margin quoted in `bps` (`100 bps = 1%`) |
| Credit Spread | $\text{Corp Yield} - \text{Gov Yield}$ | Compare matching maturities (`5y` vs `5y`) |
| Periodic Coupon | $\dfrac{\text{Annual Rate} \times \text{Par}}{\text{Payments / Year}}$ | Divide annual coupon by `2` or `4` |

---

## Issuers, Maturity & Pricing Rules

| Topic | Key Rule | Price / Risk Impact |
| :--- | :--- | :--- |
| Loans vs. Bonds | Both are B/S liabilities (`A = L + E`) | Loans nontradable, bonds tradable |
| Issuers & SPEs | Sovereign, Corp, Local, Supra, Quasi-Gov | SPE / ABS deep dive `Ch 16–18 SKIP` |
| Maturity & Tenor | `<=1y` Money · `>1y` Capital · Perpetual | Tenor = remaining time to maturity |
| Price vs. Par | Discount `< Par` · Premium `> Par` | Plain vanilla = fixed-coupon bond |
| Price vs. Yield | Inverse move (`Price ↓` $\iff$ `Yield ↑`) | Higher risk lowers demand (`Price ↓`) |

---

## Seniority, Curves & Covenants

| Topic | Key Rule | Exam / Market Impact |
| :--- | :--- | :--- |
| Zero-Coupon Bond | `$0` interim coupons, deep discount | Return = Par minus purchase price |
| Seniority Order | Senior (`Bond 1`) $>$ Junior (`Bond 4`) $>$ Equity | Higher seniority = lower credit risk |
| Contingency Rights | Issuer calls · Holder puts or converts | Call `1020`, Put `980`, Convert share |
| Yield Curve Shapes | Normal $\uparrow$ · Flat $\approx$ · Inverted $\downarrow$ | Inverted signals slowdown (`Int ↓ → GDP ↑`) |
| Bond Covenants | Affirmative (Do's) · Negative (Don'ts) | Cross-default, Pari Passu, Incurrence test |

---

## Top Lecture Exam Traps

> [!warning] Trap 1: Annualize Coupons Before Current Yield
> Always convert semiannual (`$25 × 2`) or quarterly (`$15 × 4`) cash payments into annual dollar coupons before dividing by market price.

> [!warning] Trap 2: Government Bonds Are Low Risk, Not Risk-Free
> Domestic sovereign bonds rely on tax power and currency control, so they have low default risk — never assume zero risk.

> [!warning] Trap 3: Match Maturity & Watch Credit Spreads
> Credit spreads (`BRWA 3.2% − Gov 2.3% = 90 bps`) only make sense when comparing comparable maturities (`5y` vs. `5y`).

---

## Active-Recall Practice

> [!question]- Q1: A `$1,000` par bond pays `$25` semiannually and trades at `$900`. Its current yield is closest to:
> - A. `2.78%`
> - B. `5.00%`
> - C. `5.56%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Annualize coupon (`$25 × 2 = $50`), then `$50 / $900 = 5.56%`.

> [!question]- Q2: In corporate liquidation, which creditor holds the lowest recovery priority?
> - A. Senior debt (`Bond 1`)
> - B. Junior debt (`Bond 4`)
> - C. Equity shareholders
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C — Equity holds residual claim ($E = A - L$) paid only after senior and junior debt.

> [!question]- Q3: A `5`-year corporate bond yields `6.0%` vs. a `5`-year government bond at `5.0%`. The credit spread is:
> - A. `10 bps`
> - B. `100 bps`
> - C. `11.0%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — `6.0% − 5.0% = 1.0% = 100 bps` compensating for default risk.

> [!question]- Q4: A clause allowing extra borrowing only if `Debt / EBITDA` stays below `3.0` is a:
> - A. Cross-default clause
> - B. Incurrence test
> - C. Affirmative reporting duty
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B — Incurrence tests condition restricted actions on passing specified financial ratios.

---

## Links
- Chapter Note: [[FI-01-Instrument-Features]] · Next: [[FI-02-Cheat-Sheet]] · Roadmap: [[CFA-Level-1-Roadmap]]
- Instrument Guides: [[Floating-Rate-Notes]] · [[Zero-Coupon-Bonds]] · [[Contingency-Provisions]]
- Curves & Risk: [[Yield-Curve]] · [[Credit-Spread]] · [[Bond-Covenants]] · [[Fixed-Income-Issuers-and-Credit]]
