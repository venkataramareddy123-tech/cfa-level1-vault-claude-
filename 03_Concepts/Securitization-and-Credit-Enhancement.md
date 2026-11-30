---
topic: Securitization & Credit Enhancements
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42, R45
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.235–237, 246–247), Reading 45 (pp.291–297, 311)
  - PW FIN-X Fixed Income Lecture 02 (Slides 35–36) & Lecture 03 (Slides 39–40)
tags:
  - concept
  - fixed-income
  - securitization
---

# Securitization & Credit Enhancements

> [!abstract] Core Idea
> Securitized bonds ring-fence assets inside a separate legal entity (SPE) or cover pool, lowering funding costs and boosting asset liquidity while credit enhancements shield senior investors.

![[_assets/diagrams/fi-03/fi-03-spe-securitization.svg|760]]

---

## 1. Benefits & Key Parties (`LOS 45.a, 45.b` & `L3 S39–40`)

| Economic Benefit (`LOS 45.a`) | How Securitization Helps |
| :--- | :--- |
| Lower Funding Costs | Cuts intermediation cost, lifts risk-adjusted yield |
| Stronger Legal Claim | Bankruptcy-remote SPE isolates collateral from seller risk |
| Higher Asset Liquidity | Converts illiquid loans into actively traded securities |
| More Bank Lending | Frees bank balance-sheet cash to originate new loans |
| Tailored Risk & Diversity | Matches preferred maturity/risk without loan-servicing overhead |

| Securitization Party (`LOS 45.b`) | Core Role (`Fred Motor` / `L3 S40` Bank Flow) |
| :--- | :--- |
| Seller / Depositor | Originates loans (`$100`) and sells pool (`$101`) to SPE |
| Issuer / Trust (`SPE` / `SPV`) | Separate entity buying loans and issuing ABS/MBS (`$103`) |
| Servicer | Collects EMI payments, sends notices, handles defaults |

---

## 2. ABS (via SPE) vs. Covered Bonds (`LOS 42.d`)

| Feature | ABS / MBS (SPE Structure) | Covered Bonds *(Europe)* |
| :--- | :--- | :--- |
| Asset Location | Sold off-balance-sheet to SPE/SPV | Stays on issuer's balance sheet (no SPE) |
| Bankruptcy Protection | SPE is bankruptcy remote from seller | Protected by special cover-pool law |
| Investor Recourse | Asset pool cash flows only | Dual recourse (cover pool + issuer) |
| Bad Assets | Investors absorb pool losses | Issuer must replace non-performing loans |

*(MBS = most common ABS, backed by a pool of residential or commercial mortgages.)*

---

## 3. Credit Enhancements & Waterfall (`LOS 42.d, 45.c`)

| Internal Enhancement | How It Protects Bondholders | Limitation / Trap |
| :--- | :--- | :--- |
| Overcollateralization | Collateral value exceeds par issued | Fails if defaults are correlated |
| Cash Reserve Fund | Cash set aside to cover shortfalls | Limited to reserve balance |
| Excess Spread Account | Asset yield $>$ promised bond yield | Excess cash absorbs losses or retires debt |
| Tranches (Waterfall) | Subordinated slices absorb losses first | Senior paid principal 1st (lower yield) |

![[_assets/diagrams/fi-02/fi-02-waterfall-tranches.svg|760]]

| Tranching Type (`R45, pp.293–294`) | Allocation Rule | Interest & Loss Nuance |
| :--- | :--- | :--- |
| Time Tranching (`L2 Slides 35–36`) | Senior gets all principal until repaid | Interest can still pay all tranches |
| Credit Tranching (Senior/Sub) | Sub B (`$30M`) absorbs first-loss defaults | Sub A (`$80M`) shields Senior (`$300M`) |

| External Guarantee | How It Works | Critical Exam Risk |
| :--- | :--- | :--- |
| Surety Bond | Insurer promises shortfall coverage | Exposed to guarantor downgrade risk |
| Bank Guarantee | Bank covers missed debt service | Bond rating tied to bank credit |
| Letter of Credit (LOC) | Bank lends cash for shortfalls | Same guarantor credit-deterioration risk |

---

## 4. Self-Check Recall

> [!question]- Q1: Economic benefits of securitization least likely include:
> - A. Reducing excessive lending by banks
> - B. Reducing funding costs for firms selling assets
> - C. Increasing liquidity of underlying financial assets
>
> > [!success]- Answer & Breakdown
> > Correct Answer: A (`Quiz 45.1 Q1`) — Securitization returns cash to banks so they can lend MORE, while cutting funding costs and raising liquidity.

> [!question]- Q2: How does a covered bond differ from a standard ABS?
> - A. Covered bonds use an off-balance-sheet SPE
> - B. Covered bonds keep assets on-balance-sheet with dual recourse
> - C. Covered bond issuers never replace non-performing assets
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`LOS 42.d`) — Cover pool stays on the issuer's balance sheet with dual recourse and mandatory asset replacement.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-03-Issuance-and-Trading]] · [[FI-02-Cheat-Sheet]] · [[FI-03-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
