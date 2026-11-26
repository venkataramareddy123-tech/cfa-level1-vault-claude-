---
topic: Variable & Contingent Coupon Structures
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R43
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.240–241, 244–245, 247–248), Reading 43 (pp.255–257, 261)
  - PW FIN-X Fixed Income Lecture 02 (Slides 37–41)
tags:
  - concept
  - fixed-income
  - coupon-structures
---

# Variable & Contingent Coupon Structures

> [!abstract] Core Idea
> Variable and contingent coupons adjust payouts based on market rates, preset step-up calendars, credit metrics, cash liquidity, or inflation indices.

![[_assets/diagrams/fi-02/fi-02-variable-coupons.svg|760]]

---

## 1. Non-Standard Coupon Taxonomy (`LOS 42.e`)

| Structure | Trigger / Rule | Exam Nuance |
| :--- | :--- | :--- |
| Step-Up Coupon | Preset rising coupon dates | Usually callable on step-up dates |
| Credit-Linked Coupon | Rating downgrade / leverage jump | Higher coupon increases issuer distress |
| Payment-in-Kind (PIK) | Pays interest with new bonds | Issued by cash-tight, high-leverage firms |
| Deferred / Split | `$0` initial grace period | Fits projects ramping future cash flows |
| Inflation-Linked (TIPS) | Principal or rate scales with CPI | Principal-protected bonds floor at par |

---

## 2. Step-Up vs. Credit-Linked & Inflation-Linked Mechanics (`R42 & R43`)

Step-up bonds combine rising scheduled coupons with an issuer call option on each step-up date: if market yields stay low, the issuer calls and refinances.

Credit-linked coupon bonds (`R42 p.240`) and leveraged loan triggers (`Slide 41`) raise coupons when credit worsens — distinct from `R43` Credit-Linked Notes (CLNs).

| Instrument | What Changes on Credit Deterioration | Economic Role |
| :--- | :--- | :--- |
| Leveraged Loan (`Slide 41`) | Margin `+50 bps` if `Debt/EBITDA > 3` | Compensates lenders for higher leverage |
| Credit-Linked Coupon (`R42`) | Rises on downgrade, falls on upgrade | Can worsen borrower cash distress |
| Credit-Linked Note (`R43`) | Principal redemption drops on credit event | Acts like note + short CDS |

| Inflation-Indexed Subtype (`R42 p.241`) | What Adjusts With CPI | Example / Feature |
| :--- | :--- | :--- |
| Capital-Indexed | Principal value scales with CPI | U.S. TIPS (fixed real coupon) |
| Interest-Indexed | Coupon rate scales with CPI | Principal stays fixed at par |
| Indexed-Annuity | Fully amortizing payments scale | Periodic payment adjusts for CPI |
| Indexed-Zero | Final maturity payout scales | Zero interim coupons paid |

| Structured / MTN Type (`R43 pp.255–257`) | How It Works | Key Feature |
| :--- | :--- | :--- |
| Medium-Term Notes (MTNs) | Customized maturities (`9m–100y`) | Higher yield, lower liquidity |
| Capital-Protected (Guarantee Cert) | Zero-coupon bond + call option | Principal floor + upside gain |
| Participation Instrument | Coupon tracks rate or equity index | No principal protection |
| Leveraged Inverse Floater | $C = K - k \times \text{MRR}$ (`0%` floor) | Leveraged ($k>1$) or deleveraged ($k<1$) |

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Step-Up & Leveraged Loan Triggers (`Slides 40–41`)
> | Instrument | Terms | Behavior |
> | :--- | :--- | :--- |
> | Step-Up (`Slide 40`) | `Yr 1–2: 4%`, `Yr 3–4: 5%`, `Yr 5: 6%` | Called if yields stay low |
> | Leveraged Loan (`Slide 41`) | Starts `MRR + 2.5%` | Jumps to `MRR + 3.0%` (`Debt/EBITDA > 3`) |

> [!example]- Example 2: TIPS Capital-Indexed Math (`Schweser R42, p.241`)
> `$1,000` par TIPS paying `3%` annual (`1.5%` semiannual). Six-month CPI inflation = `1%`:
>
> - Adjusted Principal: $\$1,000 \times 1.01 = \$1,010$.
> - Semiannual Coupon: $\$1,010 \times 1.5\% = \$15.15$ *(protects real purchasing power)*.

---

## 4. Self-Check Recall

> [!question]- Q1: A `10`-year bond pays `$0` for `3` years, `$229.25` in Year `3`, then `$35` semiannually. This is a:
> - A. Step-up bond
> - B. Zero-coupon bond
> - C. Deferred-coupon bond
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 42.2 Q1`) — Regular coupons are deferred for an initial grace period before the accrued `$229.25` catch-up payment.

> [!question]- Q2: Why is a step-up coupon bond typically callable by the issuer?
> - A. To force conversion into common stock
> - B. To refinance if yields sit below the higher coupon
> - C. To adjust principal for CPI inflation
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`R42 p.240`) — Issuer calls on the step-up date whenever market borrowing rates sit below the scheduled higher coupon.

> [!question]- Q3: Which inflation-indexed bond keeps the coupon rate fixed and scales principal by CPI?
> - A. Interest-indexed bond
> - B. Capital-indexed bond (TIPS)
> - C. Indexed-zero bond
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`R42 p.241`) — TIPS adjust par value with inflation so the fixed real coupon rate pays more nominal dollars.

## Appears In
- [[FI-02-Cash-Flows-and-Types]] · [[FI-02-Cheat-Sheet]] · [[Floating-Rate-Notes]] · [[Fixed-Income-Issuers-and-Credit]] · [[CFA-Level-1-Roadmap]]
