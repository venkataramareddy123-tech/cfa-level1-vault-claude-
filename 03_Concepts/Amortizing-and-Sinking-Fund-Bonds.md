---
topic: Amortizing, Balloon & Sinking Fund Bonds
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R43, R45, R46
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.238–240, 247), Reading 43 (pp.255, 258, 261, 263), Reading 45 (pp.295–296), Reading 46 (pp.316–317)
  - PW FIN-X Fixed Income Lecture 02 (Slides 20–34)
tags:
  - concept
  - fixed-income
  - amortization
  - sinking-fund
---

# Amortizing, Balloon & Sinking Fund Bonds

> [!abstract] Core Idea
> Principal schedules control how fast debt shrinks: bullet bonds defer 100% to maturity, amortizing loans pay principal continuously, and sinking funds retire slices periodically.

![[_assets/diagrams/fi-02/fi-02-amortization-schedules.svg|760]]

---

## 1. Principal Repayment Schedules (`LOS 42.e, 45.d`)

| Schedule Type | Principal Paid During Life | Final Payment (`Yr N`) | Typical Use |
| :--- | :--- | :--- | :--- |
| Bullet | `$0` (interest-only coupons) | `100%` Par + last coupon | Corporate & sovereign bonds |
| Fully Amortizing | Gradual paydown (`Prin ↑`) | Last regular `PMT` (`Bal = $0`) | Home & auto loans |
| Partially Amortizing | Partial paydown during life | Regular `PMT` + Balloon | Commercial mortgages |
| Interest-Only Lifetime | `$0` for full loan life | Full original principal balloon | Specialized IO mortgages |

---

## 2. Amortization Math & BA II Plus Workflow (`Slides 22–30`)

In fixed-payment amortizing loans, each period's interest share drops as balance falls, leaving more cash for principal paydown.

$$\text{Interest}_t = r \times \text{Opening Balance}_t \qquad \text{Principal Repaid}_t = \text{PMT} - \text{Interest}_t$$

> [!warning] BA II Plus Sign Convention & Setup
> Always run `2ND CLR TVM` and verify `P/Y = 1` before solving. Keep `PV` opposite in sign to `PMT` and `FV` (`PV = -1000`, `PMT > 0`, `FV >= 0` for lender view).

> [!example]- Example 1: Fully Amortizing 5-Year Schedule & `2ND AMORT` (`$1,000`, `5%`)
> TVM keys: `N = 5`, `I/Y = 5`, `PV = -1000`, `FV = 0` $\implies$ `CPT PMT = $230.97` *(Yr 5 `$230.98` closes `$0.01` rounding)*.
>
> `2ND AMORT` for Year 1: `P1 = 1` `ENTER` `↓` `P2 = 1` `ENTER` $\implies$ `↓ BAL = -819.03`, `↓ PRN = 180.97`, `↓ INT = 50.00`.
>
> | Year | Beginning Bal | Payment | Interest (`5%`) | Principal Repaid | Ending Bal |
> | :--- | :--- | :--- | :--- | :--- | :--- |
> | 1 | `$1,000.00` | `$230.97` | `$50.00` | `$180.97` | `$819.03` |
> | 2 | `$819.03` | `$230.97` | `$40.95` | `$190.02` | `$629.01` |
> | 3 | `$629.01` | `$230.97` | `$31.45` | `$199.52` | `$429.49` |
> | 4 | `$429.49` | `$230.97` | `$21.47` | `$209.50` | `$219.99` |
> | 5 | `$219.99` | `$230.98` | `$11.00` | `$219.99` | `$0` |

> [!example]- Example 2: Partially Amortizing with `$200` Balloon (`Slides 28–30`)
> TVM keys: `N = 5`, `I/Y = 5`, `PV = -1000`, `FV = 200` $\implies$ `CPT PMT = $194.78` *(same sign for `PMT` and `FV`!)*.
>
> | Year | Beginning Bal | Regular PMT | Interest (`5%`) | Principal Repaid | Ending Bal |
> | :--- | :--- | :--- | :--- | :--- | :--- |
> | 1 | `$1,000.00` | `$194.78` | `$50.00` | `$144.78` | `$855.22` |
> | 2 | `$855.22` | `$194.78` | `$42.76` | `$152.02` | `$703.20` |
> | 3 | `$703.20` | `$194.78` | `$35.16` | `$159.62` | `$543.58` |
> | 4 | `$543.58` | `$194.78` | `$27.18` | `$167.60` | `$375.98` |
> | 5 | `$375.98` | `$394.78` *(incl. `$200`)* | `$18.80` | `$375.98` | `$0` |

---

## 3. Sinking Funds, Serial Bonds & Reinvestment Risk (`LOS 42.e, 43.g, 46.k`)

![[_assets/diagrams/fi-02/fi-02-sinking-fund-reinvestment.svg|760]]

| Mechanism | How Retirement Works | Pros & Cons |
| :--- | :--- | :--- |
| Sinking Fund (Rates $\uparrow$) | Market price $<$ par (open-market buy) | Cuts outstanding debt and credit risk |
| Sinking Fund (Rates $\downarrow$) | Market price $>$ par (random call) | Redeemed below market + reinvestment risk |
| Serial Bonds (`R43 p.255`) | Staggered maturity dates assigned upfront | Investor knows exact redemption date |
| Term Maturity (`R43 p.255`) | All bonds mature on one date | Concentrates repayment at maturity |

Reinvestment risk is the uncertainty that early cash flows (coupons or sinking fund principal) must be reinvested at lower market rates (`8% → 5%`).

> [!example]- Sinking Fund & Reinvestment Horizon Rules (`Slides 32–34` & `R46 p.317`)
> | Topic | Scenario | Key Takeaway |
> | :--- | :--- | :--- |
> | Sinking Fund (`Slide 32`) | `$300M` issue, `20y`, `$20M/yr` from Yr `6` | `5`-year grace, full retirement by Yr `20` |
> | Reinvestment (`Slide 34`) | `8%` bond called early at `5%` rates | Proceeds reinvested at lower `5%` yield |
> | Horizon (`R46 p.317`) | Short vs. hold-to-maturity horizon | Short = price risk · Long = reinvestment |

Deep dive on horizon risk trade-off: [[Fixed-Income-Issuers-and-Credit]]

---

## 4. Self-Check Recall

> [!question]- Q1: With which corporate bond feature does an investor face the greatest risk of early random redemption?
> - A. Serial maturity structure
> - B. Sinking fund provision
> - C. Term maturity structure
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 43.2 Q1`) — Sinking fund trustees randomly call bonds when rates fall, whereas serial bonds have known maturity dates upfront.

> [!question]- Q2: A mortgage requiring a lump-sum payment equal to 100% of the original loan principal at maturity is:
> - A. A fully amortizing mortgage
> - B. A partially amortizing mortgage
> - C. An interest-only lifetime mortgage
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 45.1 Q4`) — Zero principal paid during its life means the final balloon equals 100% of original principal.

## Appears In
- [[FI-02-Cash-Flows-and-Types]] · [[FI-02-Cheat-Sheet]] · [[FI-01-Instrument-Features]] · [[CFA-Level-1-Roadmap]]
