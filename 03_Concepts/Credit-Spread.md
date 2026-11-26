---
topic: Credit Spread & Yield Spread Measures
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R44, R47
sources:
  - SchweserNotes 2020 Book 4 — Reading 44 (p.283–285, 288), Reading 47 (p.346–347, 353)
  - PW FIN-X Fixed Income Lecture 01 (Slides 31–33) & Lecture 02 (Slides 9–11)
tags:
  - concept
  - fixed-income
  - credit-spread
---

# Credit Spread & Yield Spread Measures

> [!abstract] Core Idea
> A yield spread is the extra yield a bond offers over a comparable-maturity benchmark. It reflects credit risk plus liquidity risk.

![[_assets/diagrams/fi-01/fi-01-yield-curves-spread.svg|760]]

---

## 1. Benchmark Foundations & Spread Measures (`L1 S32–33` · `LOS 44.k, 47.i`)

Government bonds carry low domestic credit risk because governments collect taxes, yet they are not completely risk-free.

Their yields act as benchmarks against riskier corporate bonds of equal maturity, where extra spread pays for credit risk.

$$\text{Credit Spread} = \text{Corporate Bond Yield} - \text{Government Bond Yield}$$

Example (`Slides 31–33`): `5y Corp 6% - 5y Gov 5% = 1% (100 bps)` · `5y BRWA 3.2% - Gov 2.3% = 0.9% (90 bps)`.

$$\text{Corporate YTM} = \underbrace{r_{\text{real}} + E[\text{Inflation}] + \text{Maturity Premium}}_{\text{Macro Benchmark Yield}} + \underbrace{\text{Liquidity Premium} + \text{Credit Spread}}_{\text{Yield Spread (Micro Risk)}}$$

| Spread Measure | Benchmark / Method | Key Rule |
| :--- | :--- | :--- |
| G-Spread | Gov yield (same or interpolated maturity) | Benchmark ages, use `actual/actual` |
| I-Spread | Swap rate (same currency & tenor) | Common for Euro corporate bonds |
| Z-Spread | Constant spread over spot curve | Accurate when spot curve slopes |
| OAS | $\text{OAS} = \text{Z-Spread} - \text{Option Value}$ | Strips embedded call yield |

---

## 2. Worked Examples (Click to Expand)

> [!example]- Example 1: Macro vs. Micro Diagnosis (`Schweser R44, pp.283–284`)
> `5y` Corp (`6.25%`) vs. `5y` Treasury (`3.50%`) $\implies$ G-Spread = `275 bps`. If Corp rises to `6.50%`:
> - Treasury rises to `3.75%` (spread stays `275 bps`) $\implies$ Macro ($r_{\text{real}}$ or inflation rose).
> - Treasury stays `3.50%` (spread widens to `300 bps`) $\implies$ Micro (credit or liquidity worsened).

> [!example]- Example 2: Z-Spread Back-Solving & OAS (`Schweser R44, pp.284–285`)
> - Z-Spread (`89.464` price, `3y` `9%` bond, spots `4%`, `8.167%`, `12.377%`):
>   $$89.464 = \frac{9}{1.04+ZS} + \frac{9}{(1.08167+ZS)^2} + \frac{109}{(1.12377+ZS)^3} \implies ZS = \mathbf{1.67\%\text{ (167 bps)}}$$
> - Back-Solving Tip: Plug middle choice `B` for `ZS` first.
> - Direction Rule: If PV $>$ price, raise `ZS` (if PV $<$ price, lower `ZS`).
> - OAS: Callable Z-spread `180 bps` $-$ call option `60 bps` $\implies \text{OAS} = \mathbf{120\text{ bps}}$.

---

## 3. Five Drivers That Move Spreads (`LOS 47.i`)

| Driver | Spreads Narrow When... | Spreads Widen When... |
| :--- | :--- | :--- |
| 1. Credit Cycle | Credit perception improves | Credit cycle deteriorates |
| 2. Economy | Growth strengthens | Economic weakness rises |
| 3. Financial Markets | Strong steady equity/bond markets | Sell-offs & high volatility |
| 4. Dealer Capital | Ample OTC market-making capital | Dealer balance sheets shrink |
| 5. Supply & Demand | Strong investor demand | Heavy new bond supply |

*(Note: Bond prices and spreads move faster than ratings, and high-yield spreads are more volatile than IG.)*

---

## 4. Self-Check Recall

> [!question]- Q1: A corporate bond trades at `+235 bps` over an interpolated 12-year U.S. Treasury yield. This is a:
> - A. G-spread
> - B. I-spread
> - C. Z-spread
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 44.4/44.5 Q4`) — Spread over an actual or interpolated government yield is a G-spread.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-01-Cheat-Sheet]] · [[Yield-Curve]] · [[Fixed-Income-Issuers-and-Credit]] · [[CFA-Level-1-Roadmap]]
