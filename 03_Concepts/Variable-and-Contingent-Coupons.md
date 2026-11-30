---
topic: Variable & Contingent Coupon Structures
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R43
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.240–241, 244–245, 247–248), Reading 43 (pp.255–257, 261)
  - PW FIN-X Fixed Income Lecture 02 (Slides 37–41) & Lecture 03 (Slides 3–8, 11)
tags:
  - concept
  - fixed-income
  - coupon-structures
---

# Variable & Contingent Coupon Structures

> [!abstract] Core Idea
> Variable and contingent coupons adjust payouts based on market rates, preset step-up calendars, credit or ESG targets, cash liquidity, or inflation indices.

![[_assets/diagrams/fi-02/fi-02-variable-coupons.svg|760]]

![[_assets/diagrams/fi-02/fi-02-special-coupons-zcb.svg|760]]

---

## 1. Non-Standard Coupon Taxonomy (`LOS 42.e` & `L3 S3–11`)

| Structure | Trigger / Rule | Exam Nuance |
| :--- | :--- | :--- |
| Step-Up Coupon | Preset rising coupon dates | Usually callable on step-up dates |
| Credit-Linked Coupon | Rating downgrade / leverage jump | Higher coupon increases issuer distress |
| Payment-in-Kind (PIK) | Pays interest with added principal | Issued by cash-tight, high-leverage firms |
| Green / ESG-Linked (`L3 S5`) | Eco projects / `CO2` target link | Modern curriculum splits Green vs. SLB |
| Deferred / Split (`L3 S11`) | `$0` initial grace period | Fits projects ramping future cash flows |

---

## 2. Step-Up, Credit-Linked & Inflation-Linked Mechanics (`R42 & R43`)

Step-up bonds combine rising scheduled coupons with an issuer call option on each step-up date: if market yields stay low, the issuer calls and refinances.

Credit-linked coupon bonds (`R42 p.240`) and leveraged loan triggers (`L2 S41`) raise coupons when credit worsens — distinct from `R43` Credit-Linked Notes (CLNs).

| Instrument | What Changes on Credit Deterioration | Economic Role |
| :--- | :--- | :--- |
| Leveraged Loan (`L2 S41`) | Margin `+50 bps` if `Debt/EBITDA > 3` | Compensates lenders for higher leverage |
| Credit-Linked Coupon (`R42`) | Rises on downgrade, falls on upgrade | Can worsen borrower cash distress |
| Credit-Linked Note (`R43`) | Principal redemption drops on credit event | Acts like note + short CDS |

| Inflation-Indexed Subtype (`R42 p.241` & `L3 S7`) | What Adjusts With CPI | Example / Feature |
| :--- | :--- | :--- |
| Capital-Indexed | Principal scales with CPI (`MIN` par floor) | U.S. TIPS (`5%` fixed rate on scaled par) |
| Interest-Indexed | Coupon rate scales (`5% → 5.5%`) | Principal stays fixed (`NOT protected`) |
| Indexed-Annuity | Fully amortizing payments scale | Periodic payment adjusts for CPI |
| Indexed-Zero | Final maturity payout scales | Zero interim coupons paid |

| Structured / MTN Type (`R43 pp.255–257`) | How It Works | Key Feature |
| :--- | :--- | :--- |
| Medium-Term Notes (MTNs) | Customized maturities (`9m–100y`) | Higher yield, lower liquidity |
| Capital-Protected (Guarantee Cert) | Zero-coupon bond + call option | Principal floor + upside gain |
| Participation Instrument | Coupon tracks rate or equity index | No principal protection |
| Leveraged Inverse Floater | $C = K - k \times \text{MRR}$ (`0%` floor) | Leveraged ($k>1$) or deleveraged ($k<1$) |

> [!info] Curriculum Era Note: Green Bonds vs. Sustainability-Linked Bonds
> Lecture 03 (`S5`) groups eco-project financing and `CO2`-linked coupon step-ups under Green Bonds, whereas modern CFA readings distinguish Green Bonds (use of proceeds) from Sustainability-Linked Bonds (`SLBs` whose coupons step up if ESG KPIs fail).

---

## 3. Worked Examples (Click to Expand)

> [!example]- Example 1: Step-Up, PIK & Leveraged Loan Triggers (`L2 S40–41` & `L3 S3–4`)
> | Instrument | Terms | Behavior |
> | :--- | :--- | :--- |
> | Step-Up (`L2 S40`) | `4%` (`Y1–2`), `5%` (`Y3–4`), `6%` (`Y5`) | Called if yields stay low |
> | Leveraged Loan (`L2 S41`) | Starts `MRR + 2.5%` | Jumps to `MRR + 3.0%` (`Debt/EBITDA > 3`) |
> | PIK Bond (`L3 S3`) | `$1,000` par at `10%` coupon | Adds `$100` debt $\to \$1,100$ new par |

> [!example]- Example 2: TIPS vs. Interest-Indexed Math (`R42 p.241` & `L3 S7–8`)
> Lecture Case (`L3 S7–8`, `5%` base, `5%` inflation): Capital-indexed TIPS scales par `$1,000 → $1,050` (`$52.50` coupon, `MIN $1,000` floor), while Interest-indexed lifts rate to `5.5%` (`$55`, unprotected par).
>
> Schweser Case (`R42 p.241`, `3%` annual / `1.5%` SA, `1%` `6m` CPI): Adjusted par `= $1,000 × 1.01 = $1,010` $\implies$ semiannual coupon `= $1,010 × 1.5% = $15.15`.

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
