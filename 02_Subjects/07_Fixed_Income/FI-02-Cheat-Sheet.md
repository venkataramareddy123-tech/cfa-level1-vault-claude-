---
topic: Fixed-Income Cash Flows and Types Cheat Sheet
subject: Fixed Income
chapter: Lecture 02 + Schweser R42, R43, R45, R46
status: active
los_verified: true
tags:
  - cheat-sheet
  - fixed-income
  - reading-42
---

# FI-02 1-Page Cheat Sheet: Cash Flows & Types

## Core Formulas & Conversions

| Metric | Formula / Rule | Watch Out For |
| :--- | :--- | :--- |
| Amortizing Split | $\text{Int}_t = r \times \text{Bal}_{t-1}$ | $\text{Prin}_t = \text{PMT} - \text{Int}_t$ |
| Balloon Payment | Final `PMT` + unamortized `FV` | Partial amortizing hits `$0` after balloon |
| FRN Coupon Rate | $\text{MRR} + \text{Credit Spread (QM)}$ | Divide annual rate by frequency (`÷ 4` Qtr) |
| Basis Points (bps) | `1 bp = 0.01%` | `75 bps = 0.75%` · `120 bps = 1.20%` |
| Inverse Floater | $C = K - k \times \text{MRR}$ | `0%` floor (leveraged when $k > 1$) |

---

## Principal & Sinking Fund Rules

| Structure / Scenario | Key Rule | Investor / Price Impact |
| :--- | :--- | :--- |
| Bullet Structure | Interest-only coupons until maturity | 100% principal repaid at maturity |
| Fully Amortizing | Constant `PMT` (Int $\downarrow$, Prin $\uparrow$) | Closing principal reaches `$0` |
| Partially Amortizing | Regular `PMT` + final balloon | Exposes borrower to refinancing risk |
| Sinking Fund (Rates $\downarrow$) | Market price $>$ par triggers call | Forces reinvestment at lower rates |
| Sinking Fund (Rates $\uparrow$) | Market price $<$ par triggers buyback | Issuer retires debt below par |

---

## Tranche & Contingent Coupon Rules

| Structure / Scenario | Key Rule | Investor / Issuer Impact |
| :--- | :--- | :--- |
| Waterfall Tranches | Principal paid Senior $\to$ Junior | Losses absorbed Junior $\to$ Senior |
| Step-Up Bond | Preset coupon jumps (`4% → 5% → 6%`) | Usually callable on step-up dates |
| Credit-Linked Coupon | Rises on downgrade, falls on upgrade | Higher coupon worsens issuer stress |
| PIK & Deferred Bonds | Interest paid in bonds / delayed | Fits leveraged or ramp-up projects |

---

## Top Exam Traps (`R42`, `R43`, `R45`)

> [!warning] Trap 1: Waterfall Interest vs. Principal
> Junior tranches wait for Senior principal to finish, but interest payments can still be paid across all tranches simultaneously.

> [!warning] Trap 2: Sinking Fund vs. Serial Bonds
> Sinking funds select bonds randomly when rates fall (creating call/reinvestment risk). Serial bonds have fixed, known maturity dates upfront.

> [!warning] Trap 3: Credit-Linked Coupon vs. R43 CLN
> Credit-linked coupon bonds raise coupons on downgrade (worsening cash strain). Structured Credit-Linked Notes (CLNs) cut principal redemption on a credit event.

---

## Active-Recall Practice

> [!question]- Q1: Over the life of a fully amortizing fixed-rate loan, each equal payment contains:
> - A. Rising interest and falling principal
> - B. Falling interest and rising principal
> - C. Constant interest and rising principal
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`LOS 42.e`) — Remaining balance shrinks each period, cutting interest and freeing more of the constant PMT for principal.

> [!question]- Q2: Under which scenario does a bondholder face the highest risk of involuntary sinking fund redemption?
> - A. Market interest rates rise above the coupon rate
> - B. Market interest rates fall below the coupon rate
> - C. The issuer issues serial bonds instead
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 43.2 Q1`) — When rates fall, market price exceeds par, so the trustee calls bonds randomly at par (creating reinvestment risk).

> [!question]- Q3: An FRN pays quarterly on `2.30%` MRR plus `75 bps`. On `$1,000` par, one quarterly coupon is closest to:
> - A. `$30.50`
> - B. `$7.625`
> - C. `$5.75`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Slide 39`) — `(2.30% + 0.75%) / 4 = 0.7625%` $\times \$1,000 = \$7.625$.

> [!question]- Q4: In a senior/subordinated ABS waterfall, pool credit losses are absorbed first by:
> - A. The Senior tranche
> - B. The Mezzanine tranche
> - C. The Junior (first-loss) tranche
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 45.1 Q3`) — Credit tranching pushes initial defaults onto the lowest-seniority tranche to protect senior ratings.

> [!question]- Q5: A `10`-year bond pays `$0` coupons for `3` years, `$229.25` in Year `3`, then `$35` semiannually. This is a:
> - A. Step-up bond
> - B. Deferred-coupon bond
> - C. Payment-in-kind bond
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.2 Q1`) — Regular coupons are deferred during an initial grace period before catch-up and steady payments start.

---

## Links
- Full Guide: [[FI-02-Cash-Flows-and-Types]] · Previous: [[FI-01-Instrument-Features]] · Roadmap: [[CFA-Level-1-Roadmap]]
