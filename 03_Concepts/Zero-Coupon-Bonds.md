---
topic: Zero-Coupon Bonds (Pure Discount Bonds)
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R44
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (p.233–234, 237–238, 248), Reading 44 (p.266–268, 277–278, 286, 289)
  - PW FIN-X Fixed Income Lecture 01 (Slide 21) & Lecture 03 (Slides 9–10)
tags:
  - concept
  - fixed-income
  - zero-coupon
---

# Zero-Coupon Bonds (Pure Discount Bonds)

> [!abstract] Core Idea
> A zero-coupon bond pays `$0` periodic interest. Issued at a deep discount, 100% of return comes from pull-to-par price appreciation until maturity.

![[_assets/diagrams/fi-01/fi-01-frn-zero-coupon.svg|760]]

---

## 1. Pricing, Pull-to-Par & Risk (`LOS 42.a, 44.a, 44.b, 44.g, 44.i`)

$$\text{Price} = \frac{\text{Par}}{\left(1 + \frac{\text{YTM}}{2}\right)^{2N}} \qquad\qquad \text{Semi-Annual YTM} = 2 \times \left[\left(\frac{\text{Par}}{\text{Price}}\right)^{\frac{1}{2N}} - 1\right]$$

| Dimension | Zero-Coupon Bond | Fixed-Coupon Bond |
| :--- | :--- | :--- |
| Interim Coupons | `$0` (zero cash strain) | Periodic cash payments |
| Reinvestment Risk | Zero (`no coupons to reinvest`) | Exposed if yields fall (`8% → 5%`) |
| Price Sensitivity | Highest (all CF at maturity) | Lower |
| Pull-to-Par | Price accretes to par (`$800 → $1,000`) | Discount rises / premium falls to par |
| STRIPS / Matching | Funds known target future outlays | Reinvests interim coupon stream |

---

## 2. Worked Examples & BA II Plus Pitfalls (`Click to Expand`)

> [!warning] Two Critical `BA II Plus` Pitfalls
> Always run `2ND CLR TVM` so residual `PMT` values don't corrupt zero-coupon answers, and set `P/Y = 1` so `N` and `I/Y` match semiannual periods cleanly.

> [!example]- Example 1: Lecture 03 Gain & Schweser Issue Discount (`L3 S9–10` & `R42 p.234`)
> - Lecture 03 (`S9–10`): Buying `$1,000` face at `$800` yields `$1,000 − $800 = $200` total gain with zero reinvestment risk (`$950 → $1,000` implies `$50` interest).
> - Schweser (`R42 p.234`): `10`-year, `$1,000` par zero yielding `7%` (`SA`): `2ND CLR TVM`, `P/Y = 1`, `N = 20`, `I/Y = 3.5`, `PMT = 0`, `FV = 1000` $\implies$ `CPT PV = -$502.57` ($\approx \mathbf{\$500}$).

> [!example]- Example 2: Semiannual YTM (`Schweser Quiz 44.3 Q2, p.277`)
> `15`-year, `$1,000` par zero-coupon bond trading at `$331.40`:
>
> | Step | BA II Plus (`2ND CLR TVM`, `P/Y = 1`) | Result |
> | :--- | :--- | :--- |
> | 1. Periods | $15 \times 2$ | `N = 30` |
> | 2. Solve `6m` Rate | `PV = -331.40`, `PMT = 0`, `FV = 1000` | `I/Y = 3.750%` |
> | 3. Annualize | $3.750\% \times 2$ | `7.500%` |

---

## 3. Original Issue Discount (OID) Tax (`LOS 42.d`)

| Bond Type | Annual Tax Rule | Basis Effect |
| :--- | :--- | :--- |
| OID / Zero-Coupon | Accretion taxed yearly as interest | Basis steps up yearly (no double tax) |
| Premium Bond | Symmetric amortization (where allowed) | Reduces taxable coupon income |

Full global markets & OID taxation quiz: [[Bond-Markets-and-Taxation]]

---

## 4. Self-Check Recall

> [!question]- Q1: A `15`-year, `$1,000` par zero-coupon bond trades at `$331.40`. Its semiannual-compounded YTM is closest to:
> - A. `3.750%`
> - B. `5.151%`
> - C. `7.500%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 44.3 Q2`) — Double the `6`-month rate (`3.750% × 2`) = `7.500%`.

> [!question]- Q2: A `$1,000`, `5%`, `20`-year annual bond yields `6.5%`. Over the next `3` years at unchanged YTM, price rises by:
> - A. `$13.62`
> - B. `$13.78`
> - C. `$13.96`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 44.1 Q4`) — Constant-yield pull-to-par moves price from `$834.72` (`N=20`) to `$848.34` (`N=17`), a `+$13.62` gain.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-01-Cheat-Sheet]] · [[FI-02-Cheat-Sheet]] · [[Bond-Markets-and-Taxation]] · [[Yield-Curve]] · [[CFA-Level-1-Roadmap]]
