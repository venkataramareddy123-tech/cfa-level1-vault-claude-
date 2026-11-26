---
topic: Securitization & Credit Enhancements
subject: Fixed Income
status: active
los_verified: true
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.235–237, 246–247), Reading 45 (pp.291–295)
  - PW FIN-X Fixed Income Lecture 02 (Slides 35–36)
tags:
  - concept
  - fixed-income
  - securitization
---

# Securitization & Credit Enhancements

> [!abstract] Core Idea
> Securitized bonds ring-fence assets inside a separate legal entity (SPE) or cover pool. Credit enhancements raise credit quality and lower borrowing yields.

---

## 1. ABS (via SPE) vs. Covered Bonds (`LOS 42.d`)

| Feature | ABS / MBS (SPE Structure) | Covered Bonds *(Europe)* |
| :--- | :--- | :--- |
| Asset Location | Sold off-balance-sheet to SPE/SPV | Stays on issuer's balance sheet (no SPE) |
| Bankruptcy Protection | SPE is bankruptcy remote from originator | Protected by special cover-pool legislation |
| Investor Recourse | Asset pool cash flows only | Dual recourse (cover pool + issuer) |
| Bad Assets | Investors absorb pool losses | Issuer must replace non-performing assets |

*(MBS = most common ABS, backed by a pool of mortgages.)*

---

## 2. Internal Credit Enhancements (`LOS 42.d`)

| Mechanism | How It Protects Bondholders | Limitation / Trap |
| :--- | :--- | :--- |
| Overcollateralization | Collateral value exceeds par issued | Fails if underlying defaults are correlated |
| Cash Reserve Fund | Cash set aside to cover pool shortfalls | Limited to reserve balance |
| Excess Spread Account | Asset yield > promised bond yield | Excess cash absorbs losses or retires principal |
| Tranches (Waterfall) | Subordinated slices absorb losses first | Senior paid principal 1st (lower yield) |

![[_assets/diagrams/fi-02/fi-02-waterfall-tranches.svg|760]]

| Tranching Type (`R45, pp.293–294`) | Allocation Rule | Interest & Loss Nuance |
| :--- | :--- | :--- |
| Time Tranching (`Slides 35–36`) | Senior gets all principal until repaid | Interest can still pay all tranches |
| Credit Tranching (Senior/Sub) | Sub B (`$30M`) absorbs first-loss defaults | Sub A (`$80M`) shields Senior (`$300M`) |

---

## 3. External Credit Enhancements (`LOS 42.d`)

| Third-Party Guarantee | How It Works | Critical Exam Risk |
| :--- | :--- | :--- |
| Surety Bond | Insurance company promises shortfall coverage | Exposed to guarantor downgrade risk |
| Bank Guarantee | Bank covers missed debt service | Bond rating tied to bank credit |
| Letter of Credit (LOC) | Bank promises to lend cash for shortfalls | Same guarantor credit-deterioration risk |

---

## 4. Self-Check Recall

> [!question]- Q1: How does a covered bond differ from a standard ABS?
> - A. Covered bonds use an off-balance-sheet SPE
> - B. Covered bonds keep assets on-balance-sheet with dual recourse
> - C. Covered bond issuers never replace non-performing assets
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`LOS 42.d`) — Cover pool stays on the issuer's balance sheet with dual recourse and mandatory asset replacement.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-02-Cheat-Sheet]] · [[FI-01-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
