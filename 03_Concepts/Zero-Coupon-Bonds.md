---
topic: Zero-Coupon Bonds (Pure Discount Bonds)
subject: Fixed Income
status: active
los_verified: true
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (p.233–234, 237–238, 248), Reading 44 (p.277–278, 286)
  - PW FIN-X Fixed Income Lecture 01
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
| Reinvestment Risk | Zero (nothing to reinvest) | Positive |
| Price Sensitivity | Highest (all CF at maturity) | Lower |
| Pull-to-Par | Price steadily accretes to par | Discount rises / premium falls to par |
| STRIPS / Matching | Treasury zeros = Spot Rates ($S_t$) | Used to match pension/insurer liabilities |

---

## 2. Worked Examples (Click to Expand)

> [!example]- Example 1: Issue Discount Intuition (`Schweser R42, p.234`)
> 10-year, `$1,000` par zero-coupon bond yielding `7%` (semiannual basis):
>
> `N = 20` · `I/Y = 3.5` · `PMT = 0` · `FV = 1000` $\implies$ `CPT PV = -$502.57` ($\approx \mathbf{\$500}$).

> [!example]- Example 2: Semiannual YTM (`Schweser Quiz 44.3 Q2, p.277`)
> 15-year, `$1,000` par zero-coupon bond trading at `$331.40`:
>
> | Step | BA II Plus | Result |
> | :--- | :--- | :--- |
> | 1. Periods | $15 \times 2$ | `N = 30` |
> | 2. Solve 6m Rate | `PV = -331.40`, `PMT = 0`, `FV = 1000` | `I/Y = 3.750%` |
> | 3. Annualize | $3.750\% \times 2$ | `7.500%` |

---

## 3. Original Issue Discount (OID) Tax (`LOS 42.d`)

| Bond Type | Annual Tax Rule | Basis Effect |
| :--- | :--- | :--- |
| OID / Zero-Coupon | Accretion taxed yearly as interest *(zero cash!)* | Basis steps up yearly (no double tax) |
| Premium Bond | Symmetric amortization (where allowed) | Reduces taxable coupon income |

---

## 4. Self-Check Recall

> [!question]- Q1: A 15-year, `$1,000` par zero-coupon bond trades at `$331.40`. Its semiannual-compounded YTM is closest to:
> - A. `3.750%`
> - B. `5.151%`
> - C. `7.500%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 44.3 Q2`) — Double the 6-month rate (`3.750% × 2`) = `7.500%`.

> [!question]- Q2: Holding a pure-discount bond to maturity is taxed as:
> - A. Interest income taxed annually over its life
> - B. Long-term capital gain only at maturity
> - C. Tax-exempt income
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 42.1 Q4`) — OID accretion is ordinary interest income yearly.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-01-Cheat-Sheet]] · [[Yield-Curve]] · [[CFA-Level-1-Roadmap]]
