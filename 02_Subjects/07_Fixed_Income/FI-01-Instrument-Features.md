---
topic: Fixed-Income Instrument Features
subject: Fixed Income
chapter: Lecture 01 + Lecture 02 (Ch 1)
sources:
  - PW FIN-X CFA L1 Fixed Income Lecture 01 (Slides 1–42)
  - PW FIN-X CFA L1 Fixed Income Lecture 02 (Slides 3–19)
status: complete
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - study-note
  - fixed-income
---

# FI-01: Fixed-Income Instrument Features

> [!info] Source & Exam Context
> - Covered: Lecture 01 (`Slides 1–42`) and Lecture 02 Ch 1 (`Slides 3–19`).
> - Exam Structure (`L1 S3`): `180` MCQs (`90` AM + `90` PM), FI weight `11–14%`.
> - Video (`L1 S41`): [Detailed Chapter One Shot (YouTube)](https://youtu.be/GyNYwtp7cDg?si=y2LYBfzBQ9kzSzON)

![[_assets/diagrams/fi-01/fi-01-overview-map.svg|760]]

---

## 1. Meaning of Fixed-Income Instruments & How Bonds Work (`L1 S4, S7–10`)

Fixed-income instruments let a borrower (issuer) raise money from investors (lenders / bondholders) and agree to repay principal, usually with interest.

| Type | Contract & Trading Feature | Real-World Example |
| :--- | :--- | :--- |
| Loans | Private agreements, generally nontradable | Bank loan to a company |
| Bonds | Standardized debt securities traded in markets | Government and corporate bonds |

When an investor buys a bond, the issuer promises periodic interest (coupons) and principal repayment per the bond contract.

- Example (`L1 S9`): `₹1,000` par at `8%` coupon pays `₹80/yr` interest plus `₹1,000` at maturity.
- Use of Funds (`L1 S10`): Bonds finance long-term projects like business expansion and infrastructure.
- Balance Sheet (`L1 S10`): Corporate loans and bonds sit under liabilities ($A = L + E$).

---

## 2. Key Features: Issuers, Maturity & Principal (`L1 S5–6, S11–15`)

### A. Issuers

The issuer borrows money by issuing bonds and is responsible for paying interest and repaying principal.

| Issuer Type | Who They Are / Role | Example |
| :--- | :--- | :--- |
| Sovereign governments | National governments raising state funds | National treasury bonds |
| Corporations | Companies financing business activities | Corporate debt |
| Local governments | State or municipal public-project funding | Toll-road municipal bonds |
| Supranational entities | International organizations operating globally | World Bank, IMF |
| Quasi-government entities | Government-sponsored or supported organizations | National railway entities |

- Special Purpose Entities (SPEs): Entities created to buy financial assets and issue asset-backed securities.
- Asset-Backed Securities (ABS): Bonds backed by underlying loan or mortgage cash flows.

> [!info] Teacher Signal (`L1 S12` / `L2 S14`: `Ch 16, 17, 18 SKIP`)
> Deep SPE and ABS/MBS mechanics are deferred to Chapters 16, 17, and 18.

Deep guide: [[Fixed-Income-Issuers-and-Credit]]

### B. Maturity & Tenor

Maturity is the date on which the final payment of a bond is due, while tenor is the time remaining until maturity.

Example (`L1 S13`): If a `10`-year bond was issued `3` years ago, its remaining tenor is `7` years.

| Original Maturity Classification | Time Horizon | Description |
| :--- | :--- | :--- |
| Money market securities | `1` year or less | Short-term debt instruments |
| Capital market securities | More than `1` year | Long-term corporate or sovereign debt |
| Perpetual bonds | No specified maturity date | Pays periodic coupons indefinitely |

### C. Principal (Par Value / Face Value) & Market Pricing

Principal (par or face value) is the contract repayment amount (`₹10,000` face repays `₹10,000` at maturity).

Bond prices quote as `%` of par (`$1,000` at `98` = `$980`), and fixed-coupon bonds are called plain vanilla bonds.

| Principal Repayment Path | How Principal Is Paid | Slide Example (`L1 S14–15`) |
| :--- | :--- | :--- |
| At maturity | Entire principal paid on maturity date | `$50/yr` coupons + `$1,000` at Year `5` |
| Gradually over time | Repaid in installments over life | Amortizing mortgage (`$300/yr` installments) |

![[_assets/diagrams/fi-01/fi-01-discount-par-premium.svg|760]]

> [!tip] Instant Intuition (`L1 S5–6`)
> Dollar coupons stay fixed (`$50/yr`). Higher issuer risk lowers demand and price (`$950` discount), while lower risk lifts demand and price (`$1,050` premium).

---

## 3. Coupon Rate, Frequency, FRNs & Zero-Coupon Bonds (`L1 S16–21`)

### A. Coupon Rate & Coupon Frequency

Coupon rate is the annual interest rate paid as a percentage of face value, while frequency sets how often interest is paid.

Example (`L1 S16–17`): `$1,000` par at `5%` pays `$50/yr` (`$25` every `6` months, or `$12.50` quarterly).

| Frequency | Payments / Year | Periodic Rate (`5%` Annual) | Cash / Period (`$1,000` Par) |
| :--- | :--- | :--- | :--- |
| Annual | `1` | `5.00%` | `$50.00` |
| Semiannual | `2` | `2.50%` | `$25.00` |
| Quarterly | `4` | `1.25%` | `$12.50` |
| Monthly | `12` | `0.4167%` | `$4.17` |

### B. Floating-Rate Notes (FRNs)

Floating-rate notes pay coupons that reset periodically using a market reference rate (MRR) plus a fixed margin in basis points (bps).

$$\text{Coupon Rate} = \text{Market Reference Rate (MRR)} + \text{Fixed Margin}$$

- Basis Points (`L1 S19`): `100 bps = 1%`, and `25 bps = 0.25%`.
- Example (`L1 S19`): `4%` MRR + `1%` margin = `5%` (`3.75% + 1% = 4.75%`).

Deep guide: [[Floating-Rate-Notes]]

### C. Zero-Coupon Bonds

Zero-coupon bonds pay no periodic interest — they issue at a discount and repay full face value at maturity.

The gap between purchase price and maturity payout equals the investor's return (assuming full repayment).

- Example 1 (`L1 S21`): `$1,000` face bought at `$500` (`10` years, `$0` coupons).
- Example 2 (`L1 S21`): `$1,000` face bought at `$950` (`2` years, `$0` coupons).

![[_assets/diagrams/fi-01/fi-01-frn-zero-coupon.svg|760]]

Deep guide: [[Zero-Coupon-Bonds]]

---

## 4. Seniority & Contingency Provisions (`L1 S22–25`)

### A. Seniority

Seniority sets creditor repayment priority in bankruptcy or liquidation ($A = L + E$, leaving equity $E = A - L$ residual).

- Debt vs. Equity: Bondholders rank above shareholders and receive contractual coupons rather than discretionary dividends.
- Senior vs. Junior (`L1 S22`): Senior (`Bond 1`) outranks junior (`Bond 4`) with lower risk.

### B. Contingency Provisions

Contingency provisions are contract clauses granting special rights to the issuer or bondholder under specified conditions.

| Option Type | Right & Mechanism | Slide Example (`L1 S24–25`) |
| :--- | :--- | :--- |
| Call option | Issuer right to repay early | Rates fall $\to$ call at `$1,020` Year `7` |
| Put option | Holder right to sell back | Rates `4% → 7%` $\to$ put `$980` Yr `6` |
| Conversion option | Holder right to convert to stock | Debt converts into issuer equity shares |

![[_assets/diagrams/fi-01/fi-01-seniority-options.svg|760]]

Deep guide: [[Contingency-Provisions]]

---

## 5. Yield Measures, Yield Curve & Credit Spreads (`L1 S26–33` · `L2 S3–11`)

### A. Yield Measures & Price–Yield Inverse Relationship

Yield measures expected return based on bond price and cash flows, moving inversely to bond price.

$$\text{Price} \uparrow \;\Longleftrightarrow\; \text{Yield} \downarrow \qquad\qquad \text{Current Yield} = \frac{\text{Annual Coupon}}{\text{Market Price}} \times 100$$

| Scenario (`L1 S26–28`, `L2 S3–6`) | Calculation / Behavior | Outcome |
| :--- | :--- | :--- |
| Par Bond (`$1,000` price, `$50` coupon) | `$50 / $1,000 × 100` | `5.00%` current yield |
| Discount Bond (`$900` price, `$50` coupon) | `$50 / $900 × 100` | `5.56%` current yield |
| Semiannual Example (`L2 S5`) | `$25 × 2 = $50/yr` annual coupon | `$50 / $950 = 5.26%` |
| Quarterly Example (`L2 S6`) | `$15 × 4 = $60/yr` annual coupon | `$60 / $950 = 6.32%` |
| Risk–Demand Link (`L1 S26`, `L2 S4`) | Lower risk (`Amazon`, `SBI`) cuts required return | Higher price vs. riskier `Suzlon` |

### B. Yield Curve

A yield curve plots yields across different maturities for the same issuer or comparable-risk securities.

![[_assets/diagrams/fi-01/fi-01-yield-curves-spread.svg|760]]

| Curve Type | Slope & Comparison | Economic / Market Signal |
| :--- | :--- | :--- |
| Normal Yield Curve | Upward (`long-term > short-term`) | Extra return for longer-term uncertainty |
| Inverted Yield Curve | Downward (`short-term > long-term`) | Slowdown or rate cuts (`Int ↓ → GDP ↑`) |
| Flat Yield Curve | Short- and long-term yields similar | Transition or policy uncertainty |

Deep guide: [[Yield-Curve]]

### C. Government Bonds & Credit Spreads

Government bonds carry low domestic credit risk due to taxation power, though they are not completely risk-free.

Government yields serve as benchmarks to price riskier corporate issuers.

$$\text{Credit Spread} = \text{Corporate Bond Yield} - \text{Government Bond Yield}$$

- Definition (`L1 S32`): Yield gap between two comparable-maturity bonds (typically corporate vs. government).
- Yield Example (`L1 S33`): `5`-year `6%` corporate minus `5%` government equals `1%` (`100 bps`).
- Chart Example (`L1 S31`): `5`-year sample `BRWA Corp` (`3.2%`) minus Gov (`2.3%`) = `90 bps`.

Deep guide: [[Credit-Spread]]

---

## 6. Sources of Repayment & Bond Covenants (`L1 S34–40` · `L2 S12–19`)

### A. Sources of Repayment

The source of repayment is where the issuer gets cash to pay interest and principal.

| Issuer / Bond Type | Source of Repayment | Slide Example (`L1 S34–36`) |
| :--- | :--- | :--- |
| Sovereign Government | Tax revenue and currency creation | Low domestic credit risk |
| Local Government | Local taxes or project fees | Toll-road revenues |
| Corporate Secured | Cash flows plus pledged collateral | Equipment or machinery claim |
| Corporate Unsecured | General company cash flows only | Unsecured corporate debt |
| Asset-Backed Securities | Underlying SPE asset pool (`Ch 16–18 SKIP`) | Mortgages or loans |

### B. Bond Covenants

Bond covenants are binding contract promises protecting bondholders, who normally hold no voting rights.

| Covenant / Clause Type | Purpose & Rule | Examples (`L1 S37–40`) |
| :--- | :--- | :--- |
| Affirmative ("Do's") | Actions issuer must perform | Reports, proceeds use, merger put |
| Cross-Default | Other debt default triggers default here | Blocks selective default |
| Pari Passu | Equal rank within peer debt tier | `Bond 1` senior vs. `Bond 5` junior |
| Negative ("Don'ts") | Restrict actions raising credit risk | Asset, collateral, debt, payout limits |

| Negative Covenant Detail | Rule (`L1 S39–40`, `L2 S18–19`) |
| :--- | :--- |
| Collateral & Asset Limits | Caps asset sales, leasebacks, and double-pledging |
| Negative Pledge & Debt | Blocks priority secured liens and extra debt |
| Payout & Incurrence Test | Caps buybacks and dividends unless `Debt / EBITDA` passes |
| Design Balance | Curbs default risk without blocking profitable opportunities |

Deep guide: [[Bond-Covenants]]

---

## Supplementary Curriculum Guides & Next Steps

- Next Chapter: [[FI-02-Cash-Flows-and-Types]] · Sheet: [[FI-01-Cheat-Sheet]]
- Roadmap: [[CFA-Level-1-Roadmap]] · Issuers & Credit: [[Fixed-Income-Issuers-and-Credit]]
- Schweser R42 Guides *(not in L1–L2)*: [[Bond-Markets-and-Taxation]] · [[Securitization-and-Credit-Enhancement]] · [[Variable-and-Contingent-Coupons]]
