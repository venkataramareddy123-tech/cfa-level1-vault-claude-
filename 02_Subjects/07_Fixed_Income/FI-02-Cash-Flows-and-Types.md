---
topic: Fixed-Income Cash Flows and Types
subject: Fixed Income
chapter: Lecture 02 (Ch 2) + Schweser R42, R45, R46
sources:
  - PW FIN-X CFA L1 Fixed Income Lecture 02 (Slides 20–43)
  - CFA 2020 Level 1 SchweserNotes Book 4 — Reading 42 (pp.237–241), Reading 43 (p.255), Reading 45 (pp.293–296), Reading 46 (pp.316–317)
status: complete
los_verified: true
tags:
  - study-note
  - fixed-income
  - reading-42
  - reading-45
---

# FI-02: Fixed-Income Cash Flows and Types

> [!info]- Source & Exam Context (`los_verified: true`)
> - Covered: Lecture 02 Chapter-2 (`Slides 20–43`) + matching Schweser sections (`LOS 42.e`, `45.c`, `45.d`, `46.a`).
> - Note on `Slides 3–19`: Chapter-1 continuation (`Yield Measures`, `Yield Curve`, `Credit Spreads`, `Repayment & Covenants`) lives in [[FI-01-Instrument-Features]].
> - Video (`Slide 42`): [Detailed Chapter One Shot (YouTube)](https://youtu.be/GyNYwtp7cDg?si=y2LYBfzBQ9kzSzON)

![[_assets/diagrams/fi-02/fi-02-overview-map.svg|760]]

---

## 1. Bullet vs. Amortizing Principal Structures (`L2 S20–31` · `LOS 42.e, 45.d`)

### A. Bullet Structure (`L2 S20–21`)

In a typical bullet bond, the entire principal (par value) is repaid in one single payment at maturity.

Periodic payments received during the bond's life are coupons, representing only interest and not principal repayment.

![[_assets/diagrams/fi-02/fi-02-amortization-schedules.svg|760]]

> [!example]- 5-Year Bullet Schedule (`$1,000` Face, `5%` Coupon, `5` Yrs = `$50/yr` — `L2 S20–21`)
> | Year | Coupon Payment | Principal Remaining |
> | :--- | :--- | :--- |
> | 1 | `$50` | `$1,000` |
> | 2 | `$50` | `$1,000` |
> | 3 | `$50` | `$1,000` |
> | 4 | `$50` | `$1,000` |
> | 5 | `$1,050` | `$0` |

### B. Fully Amortizing Loan / Bond (`L2 S22–27`)

An amortizing loan includes both interest and repayment of principal in each periodic payment, so outstanding principal gradually decreases over time.

A fully amortizing loan means the entire principal is repaid by the final payment (real-world examples: home loans and automobile loans).

- Key Observations (`L2 S27`): The interest component decreases over time, the principal repayment component increases over time, and total annual payment remains constant.
- Year 1 Calculation (`L2 S25`): Opening `$1,000` $\cdot$ Interest `5% × $1,000 = $50` $\cdot$ Payment `$230.97` $\cdot$ Principal Repaid `$230.97 − $50 = $180.97` $\cdot$ Closing `$819.03`.

> [!example]- 5-Year Fully Amortizing Schedule (`$1,000`, `5%`, `5` Yrs — `L2 S23–24`)
> BA II Plus: `N = 5`, `I/Y = 5`, `PV = -1000`, `FV = 0` $\implies$ `CPT PMT = $230.97` *(Yr 5 reflects `$0.01` rounding)*.
>
> | Year | Annual Payment | Principal Remaining |
> | :--- | :--- | :--- |
> | 1 | `$230.97` | `$819.03` |
> | 2 | `$230.97` | `$629.01` |
> | 3 | `$230.97` | `$429.49` |
> | 4 | `$230.97` | `$219.99` |
> | 5 | `$230.98` | `$0` |

### C. Partially Amortizing Bond & Structure Comparison (`L2 S28–31`)

In a partially amortizing bond, some principal is repaid during the bond's life, while a portion remains outstanding until maturity.

The remaining principal is repaid at maturity through a final lump sum called a Balloon Payment.

| Principal Structure (`L2 S31`) | Principal Repayment Pattern | Final Payment (`Yr N`) |
| :--- | :--- | :--- |
| Bullet Structure | No principal repayment during bond's life | Entire principal paid at maturity |
| Fully Amortizing Structure | Principal repaid gradually over time | Balance becomes `$0` after final payment |
| Partially Amortizing Structure | Principal repaid gradually over time | Remaining principal paid via balloon payment |
| Serial vs. Term (`Schweser R43`) | Staggered vs. single maturity date | Serial investors know exact maturity upfront |

> [!example]- 5-Year Partially Amortizing Schedule (`$200` Balloon — `L2 S28–30`)
> BA II Plus: `N = 5`, `I/Y = 5`, `PV = -1000`, `FV = 200` $\implies$ `CPT PMT = $194.78`.
>
> Year 5 total (`$394.78`) equals the `$194.78` regular payment plus the `$200` remaining principal.
>
> | Year | Regular Payment | Final Principal Outstanding |
> | :--- | :--- | :--- |
> | 1 | `$194.78` | `$855.22` |
> | 2 | `$194.78` | `$703.20` |
> | 3 | `$194.78` | `$543.58` |
> | 4 | `$194.78` | `$375.98` |
> | 5 | `$394.78` | `$0` |

Deep guide: [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 2. Sinking Fund Provision & Reinvestment Risk (`L2 S32–34` · `LOS 42.e, 46.a`)

A sinking fund provision requires the issuer to repay a portion of the bond's principal periodically during the bond's life.

The bond trustee redeems a specified amount of bonds from investors, sometimes selected randomly (`$300M` issue, `20` years, `$20M` annual redemption beginning Year `6`).

![[_assets/diagrams/fi-02/fi-02-sinking-fund-reinvestment.svg|760]]

| Aspect | Sinking Fund Impact | Key Mechanism (`L2 S32–34` & `R42`) |
| :--- | :--- | :--- |
| Advantages | Cuts outstanding debt, credit risk & maturity principal | Lowers lump-sum default pressure at maturity |
| Disadvantages | Creates reinvestment risk via early money return | Investors may have to reinvest at lower yields |
| Rates Fall (`Price > Par`) | Trustee randomly calls bonds at par | Investor suffers below-market call + lower reinvestment |
| Rates Rise (`Price < Par`) | Issuer buys bonds on open market | Satisfies sinking fund without forced call |

Reinvestment risk is the risk that an investor receives cash flows earlier than expected and is unable to reinvest them at the original yield.

- Example (`L2 S34`): Investor initially earns `8%`, sinking fund returns principal early as market rates fall to `5%` $\implies$ investor must reinvest at `5%`.
- Horizon Trade-Off (`R46 p.317`): Short investment horizons face more price risk, while long horizons face more reinvestment risk.

Deep guide: [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 3. Waterfall Structure (`L2 S35–36` · `LOS 45.c`)

Waterfall structures are commonly used in Asset-Backed Securities (ABS) and Mortgage-Backed Securities (MBS), dividing securities into tranches with different seniority and repayment priority.

![[_assets/diagrams/fi-02/fi-02-waterfall-tranches.svg|760]]

| Tranche (`L2 S35–36`) | Repayment & Principal Flow | Default Loss & Credit Profile (`R45`) |
| :--- | :--- | :--- |
| Senior Tranche | Highest priority, receives principal repayments first | Shielded by junior tiers (`$300M` Senior) |
| Mezzanine Tranche | Middle priority, waits for Senior principal | Mid-tier buffer (`$80M` Sub A) |
| Junior Tranche | Lowest priority, no principal until Senior repaid | Absorbs first losses (`$30M` Sub B), highest yield |

Key Mechanics (`L2 S36`): Principal repayments go sequentially to senior tranches first until fully repaid, while interest payments can still be made to all tranches simultaneously.

Deep guide: [[Securitization-and-Credit-Enhancement]]

---

## 4. Variable & Contingent Coupon Structures (`L2 S37–41` · `LOS 42.e`)

### A. Floating-Rate Notes (FRNs / Floaters)

Floating-rate notes pay periodic interest based on prevailing market interest rates, resetting according to a market reference rate.

![[_assets/diagrams/fi-02/fi-02-variable-coupons.svg|760]]

$$\text{Coupon Rate} = \text{Market Reference Rate (MRR)} + \text{Credit Spread}$$

- Market Reference Rate (MRR): Prevailing benchmark interest rate used to calculate the floating coupon.
- Credit Spread: Additional fixed margin paid over the reference rate to compensate investors for credit risk.
- Basis Points (bps): `1 bp = 0.01%`, `25 bps = 0.25%`, `100 bps = 1%`, and `120 bps = 1.20%`.

> [!example]- FRN Quarterly Numerical Example (`L2 S39`)
> Annualized MRR = `2.30%`, Credit Spread = `0.75%` (`75 bps`), Coupon Frequency = Quarterly, Par = `$1,000`:
>
> - Annual Coupon Rate: `2.30% + 0.75% = 3.05%` (`$30.50/yr`).
> - Quarterly Coupon Rate: `3.05% / 4 = 0.7625%`.
> - Quarterly Coupon Payment: `0.7625% × $1,000 = $7.625` per quarter.

Deep guide (Caps, Floors, Inverse Floaters, QM vs. DM): [[Floating-Rate-Notes]]

### B. Step-Up & Credit-Linked Coupon Structures (`L2 S40–41`)

| Coupon Structure | How Rate Adjusts | Example & Exam Nuance (`L2 S40–41`) |
| :--- | :--- | :--- |
| Step-Up Coupon Bonds | Increases over time on preset schedule | `Yr 1–2: 4%`, `Yr 3–4: 5%`, `Yr 5: 6%` (usually callable) |
| Leveraged Loan Trigger | Coupon margin jumps if leverage breaches limit | `MRR + 2.5%`, rises to `MRR + 3.0%` if `Debt/EBITDA > 3` |
| Credit-Linked Notes / Bonds | Rises on downgrade, may fall on upgrade | Higher credit risk demands higher coupon (adds distress) |

- Step-Up Purpose (`L2 S40`): Provides increasing interest income over time and can protect against rising interest rates (though callable on step dates if rates stay low).
- Terminology Note (`R42 vs. R43`): Lecture 02 and `R42` credit-linked coupons change coupon rate on rating moves, whereas `R43` structured Credit-Linked Notes (CLNs) reduce principal redemption on a credit event.

---

## Supplementary Curriculum Guides & Next Steps

- Chapter Links: [[FI-01-Instrument-Features]] · [[FI-02-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
- Concept Guides: [[Amortizing-and-Sinking-Fund-Bonds]] · [[Floating-Rate-Notes]] · [[Securitization-and-Credit-Enhancement]]
- Extra Schweser Coupon & Structured Notes *(PIK, Deferred, TIPS, MTNs, Capital-Protected, Participation, Inverse Floaters)*: [[Variable-and-Contingent-Coupons]]
