---
topic: Floating-Rate Notes (FRNs)
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R43, R44
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (p.240, 245), Reading 43 (p.249–250, 256–259, 263), Reading 44 (p.275–277, 287, 289)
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

## 1. Coupon Mechanics & Benchmark Evolution (`LOS 42.e, 43.b, 44.g`)

$$\text{Annualized Coupon} = \text{Reference Rate (MRR)} + \text{Quoted Margin}$$

MRR is the short-term benchmark rate that resets periodically, while the fixed quoted margin (credit spread) reflects issuer risk.

| Term | How It Works | Exam & Era Rule |
| :--- | :--- | :--- |
| MRR vs. LIBOR/SOFR | Live slides use Market Reference Rate | SOFR = Secured Overnight Financing Rate |
| Schweser 2020 Typo (`p.250`) | Mistakenly prints "structured" for SOFR | Actually Secured (repo-backed), replaces LIBOR |
| Tenor Match | MRR tenor matches reset period | `6m` SA or `90d` quarterly |
| Paid in Arrears | Rate set at period start | Cash paid at period end |
| Quoted vs. Discount Margin | `QM` contract vs. `DM` market spread | `DM` drives reset-date price drift |

---

## 2. Reset-Date Pricing (`LOS 44.g`)

| Credit Change Since Issue | QM vs. DM | Price on Reset Date |
| :--- | :--- | :--- |
| Unchanged | $\text{QM} = \text{DM}$ | Par (`100`) *(drifts slightly mid-period)* |
| Downgraded | $\text{QM} < \text{DM}$ | Discount (`< Par`) |
| Upgraded | $\text{QM} > \text{DM}$ | Premium (`> Par`) |

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Annual & Quarterly Coupon Reset (`Schweser R42 p.240 & Lecture 02 Slide 39`)
> FRN pays Market Reference Rate (MRR) + `75 bps` (`0.75%`) quoted margin on `$1,000` par.
>
> Start of period: Annualized MRR = `2.30%` (`1 bp = 0.01%`, `100 bps = 1%`).
>
> - Annual Pay: $2.30\% + 0.75\% = 3.05\% \implies \$30.50$ at year-end.
> - Quarterly Pay: $3.05\% / 4 = 0.7625\% \implies \$7.625$ per quarter.

> [!example]- Example 2: FRN Valuation (`Schweser R44, p.276`)
> `$100,000` FRN on `180`-day MRR, QM = `120 bps` (`1.20%`), `5` years left (`10` periods).
>
> On reset: `180`-day rate = `3.00%`, total discount rate ($\text{MRR} + \text{DM}$) = `4.50%` ($\text{DM} = 150\text{ bps}$).
>
> Calculator check: Run `2ND CLR TVM` and confirm `P/Y = 1` before entering periodic inputs. *(Schweser p.276 loosely says "discount margin is 4.5%" for total discount rate.)*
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

Deep dive on inverse floaters & structured coupons: [[Variable-and-Contingent-Coupons]]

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
> > Correct Answer: B (`Quiz 42.2 Q2`) — Cap limits issuer cost while Floor protects investor minimum coupon rate.

> [!question]- Q3: A debt security whose cash flows rise if a reference interest rate rises is best classified as:
> - A. A participation instrument
> - B. A capital protected instrument
> - C. A yield enhancement instrument
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 43.2 Q2`) — Floating-rate notes are participation instruments paying coupons linked to a reference rate.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-01-Cheat-Sheet]] · [[FI-02-Cheat-Sheet]] · [[Variable-and-Contingent-Coupons]] · [[CFA-Level-1-Roadmap]]
