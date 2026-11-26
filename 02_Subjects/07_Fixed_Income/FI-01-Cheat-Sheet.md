---
topic: Fixed-Income Instrument Features Cheat Sheet
subject: Fixed Income
chapter: Lecture 01 + Lecture 02 (Ch 1) + Schweser R42
status: active
los_verified: true
tags:
  - cheat-sheet
  - fixed-income
  - reading-42
---

# FI-01 1-Page Cheat Sheet: Instrument Features

## Core Formulas & Conversions

| Metric | Formula | Watch Out For |
| :--- | :--- | :--- |
| Current Yield | $\dfrac{\text{Annual Coupon}}{\text{Bond Price}} \times 100$ | Ignores gain/loss to par |
| FRN Coupon Rate | $\text{MRR} + \text{Quoted Margin}$ | `100 bps = 1%`, paid in arrears |
| Credit Spread | $\text{Corp YTM} - \text{Gov Benchmark YTM}$ | Must match maturity (`5y` vs `5y`) |
| Periodic Coupon | $\dfrac{\text{Annual Rate} \times \text{Par}}{\text{Payments / Year}}$ | Divide by `2` (SA) or `4` (Q) |
| Conversion Ratio | $\dfrac{\text{Par}}{\text{Conversion Price}}$ | $\text{Conv. Value} = \text{Ratio} \times \text{Stock}$ |

---

## Pricing, FRN & Curve Rules

| Situation / Bond | Key Rule | Price & Yield Impact |
| :--- | :--- | :--- |
| Discount / Premium | Discount: $\text{YTM} > C$ · Premium: $\text{YTM} < C$ | Inverse price–yield move |
| Yield Curve Shapes | Normal $\uparrow$ · Flat $\approx$ · Inverted $\downarrow$ | Inverted signals slowdown or cuts |
| FRN: $\text{QM} < \text{DM}$ | Credit quality worsened | Trades below par at reset |
| FRN Cap vs. Floor | Cap helps issuer · Floor helps holder | Inverse floater moves opposite MRR |
| Zero-Coupon Bond | `$0` coupons (OID taxed annually) | Zero reinvestment risk, max duration |

## Structure, Option & Market Rules

| Situation / Bond | Key Rule | Price & Structure Impact |
| :--- | :--- | :--- |
| Loans vs. Bonds | Both are B/S liabilities (`A = L + E`) | Loans nontradable, bonds tradable |
| Sinking Fund | Random call when rates fall $\downarrow$ | Adds reinvestment risk |
| Callable vs. Putable | Issuer calls · Holder puts/converts | Callable $\text{Yield} \uparrow$ · Putable $\text{Yield} \downarrow$ |
| Foreign vs. Eurobond | Foreign = host currency · Euro = non-local | Eurobond is NOT euro-only |
| ABS vs. Covered Bond | ABS = off-B/S SPE (`Ch 16–18 SKIP`) | Covered bond gives dual recourse |

---

## Top Exam Traps (`R42`–`R47`)

> [!warning] Trap 1: Zero-Coupon OID Tax
> Annual price accretion toward par is taxed yearly as ordinary interest income (not as a capital gain at maturity).

> [!warning] Trap 2: US vs. UK Debenture & External Guarantors
> US debenture = unsecured · UK debenture = collateralized. External credit enhancements lose credit quality if the guarantor is downgraded.

> [!warning] Trap 3: Credit-Linked Bonds & Sovereign Risk
> Credit-linked coupons jump on downgrade, raising default stress. Local-currency sovereign bonds are low risk, not zero risk.

---

## Active-Recall Practice

> [!question]- Q1: A dual-currency bond pays coupon interest in a currency:
> - A. Of the bondholder's choice
> - B. Other than the issuer's home currency
> - C. Other than the currency in which it repays principal
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 42.1 Q1`) — Coupons in one currency, principal in another.

> [!question]- Q2: A bond issued by a Chinese firm, denominated in yen, and traded outside Japan is a:
> - A. Panda bond
> - B. Eurobond
> - C. Foreign bond
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`LOS 42.d`) — Denominated in a currency different from where traded = Eurobond.

> [!question]- Q3: Which statement is most accurate regarding an FRN with a cap and a floor?
> - A. Cap helps bondholder and floor helps issuer
> - B. Floor helps bondholder and cap helps issuer
> - C. Quoted margin < discount margin implies price > par
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.2 Q2`) — Floor sets minimum coupon for holder while cap limits issuer cost.

> [!question]- Q4: What is the maximum price for a currently callable (non-make-whole) bond?
> - A. Par value
> - B. Call price
> - C. PV of par value
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.2 Q3`) — Issuer calls if market price exceeds call price.

> [!question]- Q5: Prohibiting an issuer from selling pledged collateral is a:
> - A. Affirmative covenant
> - B. Negative covenant
> - C. Cross-default clause
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`LOS 42.c`) — Prohibitions on borrower actions are negative covenants.

---

## Links
- Full Guide: [[FI-01-Instrument-Features]] · Roadmap: [[CFA-Level-1-Roadmap]]
