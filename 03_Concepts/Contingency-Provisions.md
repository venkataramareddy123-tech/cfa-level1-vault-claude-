---
topic: Contingency Provisions (Embedded Options)
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R44
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (p.241–245, 247–248), Reading 44 (p.274–275, 277)
  - PW FIN-X Fixed Income Lecture 01 (Slides 24–25) & Lecture 03 (Slides 12–25)
tags:
  - concept
  - fixed-income
  - embedded-options
---

# Contingency Provisions (Embedded Options)

> [!abstract] Core Idea
> Embedded options are non-separable rights inside a bond contract. Whoever holds the option benefits — shifting price and yield vs. a straight (option-free) bond.

![[_assets/diagrams/fi-01/fi-01-seniority-options.svg|760]]

![[_assets/diagrams/fi-02/fi-02-embedded-options.svg|760]]

---

## 1. Option Matrix (`LOS 42.f` & `L3 S12–25`)

$$\text{Value}_{\text{Callable}} = \text{Value}_{\text{Straight}} - \text{Value}_{\text{Call}} \qquad\qquad \text{Value}_{\text{Putable}} = \text{Value}_{\text{Straight}} + \text{Value}_{\text{Put}}$$

| Feature | Callable | Putable | Convertible |
| :--- | :--- | :--- | :--- |
| Holder | Issuer (`refinance R ↓`) | Bondholder (`reinvest R ↑`) | Bondholder (`equity upside`) |
| Trigger | Rates fall (`call 1020`) | Rates rise (`put 980 floor`) | Stock price rises $\uparrow$ |
| Price & Yield | Lower price · Higher yield | Higher price · Lower yield | Higher price · Lower yield |
| Notes | Reinvestment risk + cap | `3` exercise styles + floor | `5–10y` (straight bond floor) |

---

## 2. Call Rules, Hybrids & YTW (`R42 & R44`)

| Call / Exercise Term | Rule / Exam Key |
| :--- | :--- |
| Call Protection (Lockout) | Initial years when issuer cannot call (`5y` cushion) |
| Call Premium & Par Call | Call price drops (`102% → 101% → 100%`) |
| Price Ceiling vs. Floor | Call caps price · Put floors price |
| Exercise Styles *(also Putable)* | American (anytime), European (1 date), Bermuda |

| Advanced / Hybrid Term | Rule / Exam Key |
| :--- | :--- |
| Make-Whole Call | PV of remaining coupons + par (no cap) |
| Option-Adjusted Yield | Add call value for straight comparison |
| Yield-to-Worst (YTW) | Lowest of YTM and every yield-to-call |
| Warrants & CoCos (`L3 S24–25`) | Equity sweetener (`$10/sh`) / bank auto-convert |

> [!info] Call Schedule Date Alignment (`L3 S16` vs. `Schweser 2020 p.242`)
> Lecture 03 (`S16`) updates the `6%` `20`-year bond schedule (`102%` after `5y`, `101%` after `8y`, `100%` after `10y`) to `2022 / 2027 / 2030 / 2032` from Schweser 2020's `2012 / 2017 / 2020 / 2022` dates.

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Yield-to-Call & Yield-to-Worst (`Schweser R44, p.275`)
> `10`-yr, `6%` SA bond at `$1,020`: callable at `102` after `5y` and `100` after `8y` (`2ND CLR TVM`, `P/Y = 1`).
>
> | Measure | BA II Plus (`PMT = 30`, `PV = -1020`) | Annualized (`× 2`) |
> | :--- | :--- | :--- |
> | YTM | `N = 20`, `FV = 1000`, `CPT I/Y = 2.867%` | `5.734%` |
> | Yield-to-First Call | `N = 10`, `FV = 1020`, `CPT I/Y = 2.941%` | `5.882%` |
> | Yield-to-First Par Call | `N = 16`, `FV = 1000`, `CPT I/Y = 2.843%` | `5.686%` (YTW) |

> [!example]- Example 2: Convertible Ratios, Forced Conversion & Warrants (`R42 p.244` & `L3 S22–24`)
> `$1,000` par, `$40` conversion price, `$50` stock price (`L3 S22–24`):
> - Conversion Ratio: $\$1,000 / \$40 = \mathbf{25\text{ shares}}$.
> - Conversion Value: $25 \times \$50 = \mathbf{\$1,250}$.
> - Forced Conversion: Issuer calls below `$1,250` (`$1,020`) to force share conversion.
>
> Attached Warrant (`L3 S24`): Buying shares at `$40` when stock trades at `$50` yields `$10/share` gain before costs.

---

## 4. Self-Check Recall

> [!question]- Q1: What is the maximum price for a currently callable (non-make-whole) bond?
> - A. Par value
> - B. Call price
> - C. PV of par value
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.2 Q3`) — Issuer redeems at the call price if market price exceeds it.

> [!question]- Q2: A `4`-year, `7.125%` semiannual bond trades at `102.347%` of par (`$1,000`) and is callable at `101` in `2` years. Its YTC is closest to:
> - A. `3.167%`
> - B. `5.664%`
> - C. `6.334%`
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 44.3 Q3`) — `N = 4`, `PMT = 35.625`, `PV = -1023.47`, `FV = 1010` $\implies$ `CPT I/Y = 3.167% × 2 = 6.334%`.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-01-Cheat-Sheet]] · [[FI-02-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
