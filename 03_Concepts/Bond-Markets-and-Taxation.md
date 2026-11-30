---
topic: Bond Markets, Currencies & Taxation
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R42
sources:
  - SchweserNotes 2020 Book 4 — Reading 42 (pp.234–238, 246–248)
  - PW FIN-X Fixed Income Lecture 03 (Slides 26–37)
tags:
  - concept
  - fixed-income
  - bond-markets
---

# Bond Markets, Currencies & Taxation

> [!abstract] Core Idea
> Where a bond is issued, which currency it uses, whether ownership is recorded, and how cash flows arrive govern regulation, Sharia compliance, and tax treatment.

![[_assets/diagrams/fi-02/fi-02-global-markets-tax.svg|760]]

---

## 1. Global Bond Markets, Ownership & Sukuk (`LOS 42.d` & `L3 S26–33`)

| Type | Issuer & Trading Market | Currency | Key Rule |
| :--- | :--- | :--- | :--- |
| Domestic | Home issuer in home market | Home currency (`INR` in India) | Local regulator governs |
| Foreign *(Int'l)* | Foreign issuer in host market | Host currency (`UK USD` in US) | Yankee (US) · Panda (China) |
| Eurobond *(Int'l)* | Outside single-country jurisdiction | Any currency (`Eurodollar`, `Euroyen`) | Less regulation, NOT euro-only |
| Global *(Int'l)* | `>=1` domestic + Eurobond market | Any major currency | Broadest multi-market trading |

Bearer, Registered, Sukuk & Debenture Notes:

- Bearer vs. Registered (`L3 S31`): Physical holder owns bearer · issuer records registered owners.
- Sukuk (`L3 S33`): Sharia-compliant bonds paying rent or asset returns instead of interest.
- Debenture Trap (`R42 p.236`): Unsecured debt in U.S., but collateral-backed in Great Britain.

> [!example]- Quick Eurobond Trap (`Schweser R42 p.235` & `L3 S28–29`)
> A bond issued by a Chinese firm, denominated in Japanese yen (`JPY`), and sold outside Japan (`e.g., UK`) is a Eurobond (`euroyen` bond) — even though neither Europe nor the euro is involved. Eurobonds can use any currency (`USD`, `JPY`, `NZD`, `INR`) outside that currency's home jurisdiction.

---

## 2. Currency Provisions (`LOS 42.a`)

| Provision | How Payments Work | Why Used |
| :--- | :--- | :--- |
| Single-Currency | Coupons + principal in one currency | Volatile-currency issuers borrow in USD / EUR |
| Dual-Currency | Coupons in Currency A, par in B | Matches issuer cash flows across currencies |
| Currency-Option | Bondholder picks payment currency | Valuable investor option $\implies$ lower yield |

---

## 3. Bond Taxation Rules (`LOS 42.d` & `L3 S34–37`)

| Tax Item | Standard Tax Treatment | Critical Exam Trap |
| :--- | :--- | :--- |
| Coupon Interest | Taxed as ordinary income | U.S. munis exempt (fed + home state) |
| Pre-Maturity Sale | Capital gain or loss (`$50` / `-$50`) | Long-term holdings get lower tax rates |
| Original Issue Discount | Accretion taxed yearly as interest | Taxed without cash, basis rises yearly |
| Premium Bonds | Symmetric amortization (if allowed) | `$50` premium cuts taxable `$100` coupon |

Deep dive on pure-discount pricing: [[Zero-Coupon-Bonds]]

---

## 4. Self-Check Recall

> [!question]- Q1: A dual-currency bond pays coupon interest in a currency:
> - A. Of the bondholder's choice
> - B. Other than the issuer's home currency
> - C. Other than the currency it repays principal
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 42.1 Q1`) — Coupons pay in one currency and principal repays in another.

> [!question]- Q2: Holding a pure-discount bond to maturity is taxed as:
> - A. Capital gain at maturity
> - B. Ordinary interest income over its life
> - C. Tax-exempt income
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 42.1 Q4`) — OID accretion is imputed as annual interest income with matching annual basis step-up.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-02-Cash-Flows-and-Types]] · [[FI-03-Issuance-and-Trading]] · [[FI-02-Cheat-Sheet]] · [[FI-03-Cheat-Sheet]] · [[Zero-Coupon-Bonds]] · [[CFA-Level-1-Roadmap]]
