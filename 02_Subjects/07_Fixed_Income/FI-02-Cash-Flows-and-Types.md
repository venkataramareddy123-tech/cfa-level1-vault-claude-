---
topic: Fixed-Income Cash Flows and Types
subject: Fixed Income
chapter: Lecture 02 (Ch 2)
sources:
  - PW FIN-X CFA L1 Fixed Income Lecture 02 (Slides 20–43)
status: complete
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - study-note
  - fixed-income
---

# FI-02: Fixed-Income Cash Flows and Types

> [!info] Source & Exam Context
> - Covered: Lecture 02 Chapter 2 (`Slides 20–43`).
> - Bridge Note (`Slides 3–19`): Lecture 02 Ch-1 continuation lives in [[FI-01-Instrument-Features]].
> - Video (`Slide 42`): [Detailed Chapter One Shot (YouTube)](https://youtu.be/GyNYwtp7cDg?si=y2LYBfzBQ9kzSzON)

![[_assets/diagrams/fi-02/fi-02-overview-map.svg|760]]

---

## 1. Bullet vs. Amortizing Principal Structures (`L2 S20–31`)

### A. Bullet Structure (`L2 S20–21`)

In a bullet bond, the entire principal (par value) is repaid in one lump sum at maturity.

Periodic payments during the bond's life are coupons, representing interest only with zero principal reduction.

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

An amortizing loan includes both interest and principal in each periodic payment, shrinking principal over time.

A fully amortizing loan repays 100% of principal by the final payment (examples: home loans and auto loans).

- Interest Share (`L2 S27`): The interest portion decreases every period as balance falls.
- Principal Share (`L2 S27`): The principal repayment portion increases every period.
- Total Payment (`L2 S27`): Total periodic payment remains constant across all periods.

| Year 1 Breakdown (`L2 S25`) | Amount (`$1,000` Par, `5%`) | Formula / Check |
| :--- | :--- | :--- |
| Opening Principal | `$1,000.00` | Initial loan balance |
| Interest Paid | `$50.00` | `5% × $1,000` |
| Constant Payment | `$230.97` | Level annual installment |
| Principal Repaid | `$180.97` | `$230.97 − $50.00` |
| Closing Balance | `$819.03` | `$1,000 − $180.97` |

> [!example]- 5-Year Fully Amortizing Schedule (`$1,000`, `5%`, `5` Yrs — `L2 S23–24`)
> Year 5 `$230.98` absorbs `$0.01` rounding. See [[Amortizing-and-Sinking-Fund-Bonds]] for `BA II Plus` steps.
>
> | Year | Annual Payment | Principal Remaining |
> | :--- | :--- | :--- |
> | 1 | `$230.97` | `$819.03` |
> | 2 | `$230.97` | `$629.01` |
> | 3 | `$230.97` | `$429.49` |
> | 4 | `$230.97` | `$219.99` |
> | 5 | `$230.98` | `$0` |

### C. Partially Amortizing Bond & Structure Comparison (`L2 S28–31`)

In a partially amortizing bond, some principal repays gradually while a remaining portion stays until maturity.

The remaining balance repays at maturity via a final lump sum called a Balloon Payment.

| Principal Structure (`L2 S31`) | Principal Repayment Pattern | Final Payment (`Yr N`) |
| :--- | :--- | :--- |
| Bullet Structure | No principal repaid during life | Entire principal paid at maturity |
| Fully Amortizing Structure | Principal repaid gradually over life | Balance hits `$0` after last payment |
| Partially Amortizing Structure | Principal repaid gradually over life | Remaining principal paid as balloon |

> [!example]- 5-Year Partially Amortizing Schedule (`$200` Balloon — `L2 S28–30`)
> Regular annual payment = `$194.78`. Year 5 total (`$394.78`) adds the `$200` balloon.
>
> | Year | Regular Payment | Final Principal Outstanding |
> | :--- | :--- | :--- |
> | 1 | `$194.78` | `$855.22` |
> | 2 | `$194.78` | `$703.20` |
> | 3 | `$194.78` | `$543.58` |
> | 4 | `$194.78` | `$375.98` |
> | 5 | `$394.78` | `$0` |

Deep guide (incl. `BA II Plus`, `2ND AMORT`, Serial vs. Term): [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 2. Sinking Fund Provision & Reinvestment Risk (`L2 S32–34`)

A sinking fund provision requires the issuer to retire a portion of principal periodically during the bond's life.

The bond trustee redeems a preset share from bondholders, sometimes randomly (`$300M`, `20y`, `$20M/yr` from Yr `6`).

![[_assets/diagrams/fi-02/fi-02-sinking-fund-reinvestment.svg|760]]

| Aspect (`L2 S32–34`) | Sinking Fund Impact | Key Mechanism |
| :--- | :--- | :--- |
| Advantages | Cuts debt balance and credit risk | Reduces lump-sum default pressure at maturity |
| Disadvantages | Creates reinvestment risk via early return | Forces reinvestment at lower yields |

Reinvestment risk is the risk of receiving cash flows earlier than expected and failing to earn the original yield.

- Example (`L2 S34`): Investor earns `8%`, early call at `5%` forces lower reinvestment.

Deep guide (incl. open-market buybacks & horizon trade-off): [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 3. Waterfall Structure (`L2 S35–36`)

Waterfall structures appear in ABS and MBS deals, splitting securities into tranches with ranked seniority and repayment priority.

![[_assets/diagrams/fi-02/fi-02-waterfall-tranches.svg|760]]

| Tranche (`L2 S35–36`) | Priority Tier | Principal & Loss Rule |
| :--- | :--- | :--- |
| Senior Tranche | Highest priority | Receives principal repayments first |
| Mezzanine Tranche | Middle priority | Waits for Senior principal completion |
| Junior Tranche | Lowest priority | Paid last, absorbs initial defaults |

Key Mechanics (`L2 S36`): Principal goes sequentially to senior tranches first until repaid, while interest can pay all tranches simultaneously.

Deep guide: [[Securitization-and-Credit-Enhancement]]

---

## 4. Variable & Contingent Coupon Structures (`L2 S37–41`)

### A. Floating-Rate Notes (FRNs / Floaters)

Floating-rate notes pay periodic interest tied to current market rates, resetting via a market reference rate.

![[_assets/diagrams/fi-02/fi-02-variable-coupons.svg|760]]

$$\text{Coupon Rate} = \text{Market Reference Rate (MRR)} + \text{Credit Spread}$$

- Market Reference Rate: Benchmark rate used to compute the floating coupon.
- Credit Spread: Fixed margin over MRR compensating investors for credit risk.
- Basis Points: `1 bp = 0.01%`, `25 bps = 0.25%`, `100 bps = 1%`.

> [!example]- FRN Quarterly Numerical Example (`L2 S39`)
> Annualized MRR = `2.30%`, Credit Spread = `0.75%` (`75 bps`), Quarterly Pay, `$1,000` Par:
>
> - Annual Coupon Rate: `2.30% + 0.75% = 3.05%` (`$30.50/yr`).
> - Quarterly Coupon Rate: `3.05% / 4 = 0.7625%`.
> - Quarterly Coupon Payment: `0.7625% × $1,000 = $7.625` per quarter.

Deep guide (Caps, Floors, Inverse Floaters, QM vs. DM): [[Floating-Rate-Notes]]

### B. Step-Up & Credit-Linked Coupon Structures (`L2 S40–41`)

| Coupon Structure | How Rate Adjusts | Slide Example (`L2 S40–41`) |
| :--- | :--- | :--- |
| Step-Up Coupon Bonds | Increases on preset schedule | `Yr 1–2: 4%`, `Yr 3–4: 5%`, `Yr 5: 6%` |
| Leveraged Loan Trigger | Spread rises on leverage breach | `MRR + 2.5%` → `3.0%` (`Debt/EBITDA > 3`) |
| Credit-Linked Notes / Bonds | Rises on downgrade, drops on upgrade | Protects yield but raises issuer stress |

- Step-Up Purpose (`L2 S40`): Delivers rising coupons and helps protect against rising rates.

Deep guide (R42 vs. R43 CLN, PIK, Deferred, TIPS): [[Variable-and-Contingent-Coupons]]

---

## Supplementary Curriculum Guides & Next Steps

- Chapter Links: [[FI-01-Instrument-Features]] · [[FI-02-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
- Concept Guides: [[Amortizing-and-Sinking-Fund-Bonds]] · [[Floating-Rate-Notes]] · [[Securitization-and-Credit-Enhancement]]
- Extra Schweser Coupons: [[Variable-and-Contingent-Coupons]]
