---
topic: Floating-Rate Notes (FRNs)
subject: Fixed Income
status: active
los_verified: true
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (p.240, 245), Reading 43 (p.249–250, 256–257), Reading 44 (p.275–276, 287)
  - PW FIN-X Fixed Income Lecture 01 & Lecture 02 (Slides 37–39)
tags:
  - concept
  - fixed-income
  - frn
---

# Floating-Rate Notes (FRNs)

> [!abstract] Core Idea
> An FRN pays variable coupons equal to a short-term market reference rate (MRR) plus a fixed quoted margin. Periodic resets keep prices near par.

![[_assets/diagrams/fi-01/fi-01-frn-zero-coupon.svg|760]]

---

## 1. Coupon Mechanics (`LOS 42.e, 43.b, 44.g`)

$$\text{Annualized Coupon} = \text{Reference Rate (MRR)} + \text{Quoted Margin}$$

MRR is the benchmark short-term rate that resets periodically, while the fixed credit spread (quoted margin) reflects issuer credit risk.

| Term | How It Works | Exam Rule |
| :--- | :--- | :--- |
| LIBOR (`LOS 43.b`) | 18-bank survey (trimmed mean) for 1d–1y | Replaced post-2021 by repo rate SOFR *(overnight)* |
| Tenor Match | MRR tenor matches reset period | 6m SA or 90d quarterly |
| Paid in Arrears | Rate set at period start | Cash paid at period end |
| Quoted Margin (QM) | Fixed contract spread (`100 bps = 1%`) | Can be negative for ultra-safe issuers |
| Discount Margin (DM) | Spread required by market today | Drives price moves on reset dates |

---

## 2. Reset-Date Pricing (`LOS 44.g`)

| Credit Change Since Issue | QM vs. DM | Price on Reset Date |
| :--- | :--- | :--- |
| Unchanged | $\text{QM} = \text{DM}$ | Par (`100`) *(can drift slightly between resets)* |
| Downgraded | $\text{QM} < \text{DM}$ | Discount (`< Par`) |
| Upgraded | $\text{QM} > \text{DM}$ | Premium (`> Par`) |

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Annual & Quarterly Coupon Reset (`Schweser R42 p.240 & Lecture 02 Slide 39`)
> FRN pays Market Reference Rate (MRR) + 75 bps (`0.75%`) credit spread (quoted margin) on `$1,000` par.
>
> Start of period: Annualized MRR = `2.30%` (`1 bp = 0.01%`, `100 bps = 1%`, `120 bps = 1.20%`).
>
> - Annual Pay: $2.30\% + 0.75\% = 3.05\% \implies \$30.50$ at year-end.
> - Quarterly Pay: $3.05\% / 4 = 0.7625\% \implies \$7.625$ per quarter.

> [!example]- Example 2: FRN Valuation (`Schweser R44, p.276`)
> `$100,000` FRN on 180-day LIBOR, QM = `120 bps` (`1.20%`), `5` years left (`10` periods).
>
> On reset: 180-day LIBOR = `3.00%`, total required discount rate ($\text{MRR} + \text{DM}$) = `4.50%` ($\text{DM} = 150\text{ bps}$).
>
> *(Note: Schweser p.276 loosely says "discount margin is 4.5%" to mean total `3.0% + 1.5%` discount rate.)*
>
> | Step | Formula / BA II Plus | Result |
> | :--- | :--- | :--- |
> | 1. Periodic Coupon | $(3.00\% + 1.20\%) / 2$ | `2.10%` (`PMT = 2.1`) |
> | 2. Periodic Discount | $4.50\% / 2$ | `2.25%` (`I/Y = 2.25`) |
> | 3. Present Value | `N = 10`, `FV = 100`, `CPT PV` | `-98.67` (`$98,670` Discount) |

---

## 4. FRN Variations (`LOS 42.e, 43.h`)

| Variant | Rule | Who Benefits / Purpose |
| :--- | :--- | :--- |
| Cap | Maximum coupon ceiling | Issuer (caps borrowing cost) |
| Floor | Minimum coupon floor | Bondholder (guarantees income) |
| Inverse Floater | $C = K - k \times \text{MRR}$ (`0%` floor) | Leveraged ($k>1$) or Deleveraged ($k<1$) |
| Bank ALM | Banks match variable deposits with FRNs | Stabilizes bank net interest spread |

---

## 5. Self-Check Recall

> [!question]- Q1: An FRN has a quoted margin of `+50 bps` and a required discount margin of `+75 bps`. On reset, its price will be:
> - A. Equal to par value
> - B. Less than par value
> - C. Greater than par value
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 44.3 Q4`) — Promised spread (`+50 bps`) < market required (`+75 bps`), so price < par.

> [!question]- Q2: Who benefits from an FRN cap vs. an FRN floor?
> - A. Cap helps bondholder and Floor helps issuer
> - B. Cap helps issuer and Floor helps bondholder
> - C. Both help bondholder
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.2 Q2`) — Cap limits issuer cost while Floor protects investor minimum rate.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-02-Cheat-Sheet]] · [[FI-01-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
