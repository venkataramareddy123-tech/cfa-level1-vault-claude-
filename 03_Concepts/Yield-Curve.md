---
topic: Yield Curve & Term Structure
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R44
sources:
  - SchweserNotes 2020 Book 4 — Reading 44 (p.278–283, 287–290)
  - PW FIN-X Fixed Income Lecture 01
tags:
  - concept
  - fixed-income
  - yield-curve
---

# Yield Curve & Term Structure

> [!abstract] Core Idea
> A yield curve plots yields across maturities for comparable-risk bonds. CFA Level 1 tests three shapes, four curve types, and converting between spot and forward rates.

![[_assets/diagrams/fi-01/fi-01-yield-curves-spread.svg|760]]

---

## 1. Shapes & Four Curve Types (`LOS 44.i`)

| Shape | Slope | Market Signal |
| :--- | :--- | :--- |
| Normal | Upward (Long $>$ Short) | Maturity risk premium |
| Inverted | Downward (Short $>$ Long) | Slowdown / expected rate cuts |
| Flat | Horizontal (Short $\approx$ Long) | Macro or policy transition |

| Curve Type | What It Plots | Market Status (`Quiz 44.4 Q1`) |
| :--- | :--- | :--- |
| Spot (Zero / Strip) | Zero-coupon government yields ($S_t$) | Used for arbitrage-free valuation |
| Coupon Curve | Coupon bond YTMs | Observed directly in market |
| Forward Curve | Future short-term rates ($1y1y, 2y1y$) | Can be observed in forward markets |
| Par Curve | Hypothetical coupon giving `Price = 100` | Purely theoretical (built from spots) |

---

## 2. Core Equations & Compounding Caveat (`LOS 44.i, 44.j`)

| Relationship | Exact Formula | Quick Shortcut *(Approx Only)* |
| :--- | :--- | :--- |
| Par Coupon | $\dfrac{PMT}{1+S_1} + \dfrac{PMT}{(1+S_2)^2} + \dfrac{PMT+100}{(1+S_3)^3} = 100$ | Solve algebraically for $PMT$ |
| Spot from Forwards | $S_N = [(1+S_1)(1+1y1y)\cdots]^{1/N} - 1$ | Simple average of rates |
| Forward from Spots | $1y1y = \dfrac{(1+S_2)^2}{1+S_1} - 1$ | $(2 \times S_2) - S_1$ |
| Price via Forwards | $\sum \dfrac{CF_t}{(1+S_1)(1+1y1y)\cdots(1+(t-1)y1y)}$ | Matches spot discounting |

> [!warning] Exact Compounding Caveat
> Simple-average shortcuts only approximate exact geometric compounding. Whenever yields are high, curves slope steeply, or choices sit close together, always compute exact $(1 + S_t)^t$ ratios.

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Par Curve Coupon (`p.279` + Algebraic / `BA II Plus` Step)
> Given $S_1 = 1\%$, $S_2 = 2\%$, $S_3 = 3\%$:
> $$\frac{PMT}{1.01} + \frac{PMT}{(1.02)^2} + \frac{PMT + 100}{(1.03)^3} = 100$$
> - Factor $PMT$: $PMT \times (0.99010 + 0.96117 + 0.91514) = 100 - 91.5142 \implies 2.8664 \times PMT = 8.4858 \implies PMT = \mathbf{2.96\%}$.
> - `BA II Plus` check: Store $100/1.03^3 = 91.5142$, then `(100 − 91.5142) ÷ 2.8664 = 2.960%`.

> [!example]- Example 2: Spot Rate from Forwards (`p.280`)
> $S_1 = 2\%$, $1y1y = 3\%$, $2y1y = 4\%$:
> $$S_3 = [(1.02)(1.03)(1.04)]^{1/3} - 1 = \mathbf{2.997\%} \quad\text{(Approx: } (2+3+4)/3 = 3\%\text{)}$$

> [!example]- Example 3: Multi-Period Forward `2y2y` (`p.282`)
> $S_2 = 6\%$, $S_4 = 8\%$:
> $$2y2y = \left[\frac{(1.08)^4}{(1.06)^2}\right]^{1/2} - 1 = \mathbf{10.04\%} \quad\text{(Approx: } (4\times 8 - 2\times 6)/2 = 10\%\text{)}$$

> [!example]- Example 4: Bond Price via Forwards (`p.283`)
> `3`-yr, `5%` annual `$1,000` bond with $S_1=4\%$, $1y1y=5\%$, $2y1y=6\%$:
> $$\text{Price} = \frac{50}{1.04} + \frac{50}{(1.04)(1.05)} + \frac{1,050}{(1.04)(1.05)(1.06)} = \mathbf{\$1,000.98}$$

---

## 4. Self-Check Recall

> [!question]- Q1: Which yield curve is least likely to consist of observed market yields?
> - A. Forward yield curve
> - B. Par bond yield curve
> - C. Coupon bond yield curve
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 44.4/44.5 Q1`) — Par curve is constructed theoretically from spot rates.

> [!question]- Q2: With `4`-year spot `9.45%` and `3`-year spot `9.85%`, the `1`-year forward rate `3` years ahead (`3y1y`) is closest to:
> - A. `8.258%`
> - B. `9.850%`
> - C. `11.059%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 44.4/44.5 Q2`) — $(1.0945)^4 / (1.0985)^3 - 1 = 8.258\%$ (approx: $4(9.45\%) - 3(9.85\%) = 8.25\%$).

> [!question]- Q3: Given `S1 = 5.5%`, `1y1y = 7.63%`, `2y1y = 12.18%`, `3y1y = 15.5%`, a `4`-year `10%` annual `$1,000` bond is closest to:
> - A. `$996`
> - B. `$1,009`
> - C. `$1,086`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 44.4/44.5 Q3`) — Compounded forward discounting sums $94.79 + 88.07 + 78.51 + 747.66 = \$1,009.03$.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-01-Cheat-Sheet]] · [[Credit-Spread]] · [[Zero-Coupon-Bonds]] · [[CFA-Level-1-Roadmap]]
