---
topic: Fixed-Income Instrument Features
subject: Fixed Income
chapter: Lecture 01 + Lecture 02 (Ch 1) + Schweser R42
sources:
  - PW FIN-X CFA L1 Fixed Income Lecture 01 (Slides 1–42)
  - PW FIN-X CFA L1 Fixed Income Lecture 02 (Slides 3–19)
  - CFA 2020 Level 1 SchweserNotes Book 4 — Reading 42 (pp.232–248)
status: complete
los_verified: true
tags:
  - study-note
  - fixed-income
  - reading-42
---

# FI-01: Fixed-Income Instrument Features

> [!info]- Source & Exam Context (`los_verified: true`)
> - Covered: Lecture 01 (`Slides 1–42`) + Lecture 02 Ch-1 (`Slides 3–19`) + Schweser R42.
> - Exam Structure (`L1 S3`): `180` MCQs (`90` AM `9:00–11:15` + `90` PM `11:45–2:00`), FI weight `11–14%`.
> - Video (`L1 S41` / `L2 S42`): [Detailed Chapter One Shot (YouTube)](https://youtu.be/GyNYwtp7cDg?si=y2LYBfzBQ9kzSzON)

![[_assets/diagrams/fi-01/fi-01-overview-map.svg|760]]

---

## 1. Meaning of Fixed-Income Instruments & How Bonds Work (`L1 S4, S7–10` · `LOS 42.a`)

Fixed-income instruments let a borrower (issuer) raise money from investors (lenders / bondholders) and agree to repay the borrowed amount, usually with interest.

| Type | Contract & Trading Feature | Real-World Example |
| :--- | :--- | :--- |
| Loans | Private agreements, generally nontradable (not easily traded) | Bank loan to a company |
| Bonds | Standardized debt securities bought and sold in markets | Government bonds and corporate bonds |

When an investor buys a bond, the issuer promises periodic interest (coupons) and principal repayment per the bond's terms.

- Example (`L1 S9`): Face value `₹1,000`, coupon rate `8%` $\implies$ `₹80` annual interest + `₹1,000` principal at maturity.
- Use of Funds (`L1 S10`): Funds raised through bonds fund long-term investments like business expansion and infrastructure projects.
- Balance Sheet (`L1 S10`): For a corporate issuer, loans and bonds are classified as liabilities on the balance sheet ($A = L + E$).

---

## 2. Key Features: Issuers, Maturity & Principal (`L1 S5–6, S11–15` · `LOS 42.a`)

### A. Issuers

The issuer is the entity borrowing money by issuing bonds and is responsible for paying interest and repaying principal.

| Issuer Type | Who They Are / Role | Example |
| :--- | :--- | :--- |
| Sovereign governments | National governments issuing bonds to raise funds | National treasury bonds |
| Corporations | Companies issuing bonds to finance business activities | Corporate debt |
| Local governments | State or municipal authorities funding public projects | Municipal / toll-road bonds |
| Supranational entities | International organizations operating globally | World Bank, IMF |
| Quasi-government entities | Organizations supported or sponsored by government | National railway entities |

- Special Purpose Entities (SPEs): Entities created to purchase financial assets and issue asset-backed securities.
- Asset-Backed Securities (ABS): Bonds backed by cash flows from underlying assets like loans or mortgages.

> [!info] Teacher Signal (`L1 S12` / `L2 S14`: `Ch 16, 17, 18 SKIP`)
> Deep SPE and ABS/MBS mechanics are deferred to Chapters 16, 17, and 18.

### B. Maturity & Tenor

Maturity is the date on which the final payment of a bond is due, while tenor is the time remaining until maturity.

Example (`L1 S13`): If a `10`-year bond was issued `3` years ago, its remaining tenor is `7` years.

| Original Maturity Classification | Time Horizon | Description |
| :--- | :--- | :--- |
| Money market securities | `1` year or less | Short-term debt instruments |
| Capital market securities | More than `1` year | Long-term corporate or sovereign debt |
| Perpetual bonds | No specified maturity date | Pays periodic coupons indefinitely |

### C. Principal (Par Value / Face Value) & Market Pricing

Principal (par value or face value) is the amount the issuer must repay under the bond contract (e.g., `₹10,000` face value repays `₹10,000` at maturity).

Bond prices quote as `%` of par (e.g., `$1,000` par quoted at `98` = `$980`), and fixed-coupon bonds are called plain vanilla bonds.

| Principal Repayment Path | How Principal Is Paid | Slide Example (`L1 S14–15`) |
| :--- | :--- | :--- |
| At maturity | Entire principal repaid on the maturity date | `$50/yr` coupons + `$1,000` at Year `5` |
| Gradually over time | Repaid in installments over instrument's life | Amortizing mortgage (`$300/yr` installments) |

![[_assets/diagrams/fi-01/fi-01-discount-par-premium.svg|760]]

> [!tip] Instant Intuition (`L1 S5–6`)
> Dollar coupons stay fixed (`$50/yr`). Higher issuer risk lowers demand and price (`$950` discount), while lower risk and higher demand lift price (`$1,050` premium).

---

## 3. Coupon Rate, Frequency, FRNs & Zero-Coupon Bonds (`L1 S16–21` · `LOS 42.a, 42.e`)

### A. Coupon Rate & Coupon Frequency

Coupon rate is the annual interest rate paid to bondholders as a percentage of face value, while coupon frequency specifies how often interest is paid.

Example (`L1 S16–17`): Face value `$1,000` at `5%` coupon pays `$50` annually (`$25` every `6` months at `2.5%` semiannual, or `$12.50` quarterly).

| Frequency | Payments / Year | Periodic Rate (`5%` Annual) | Cash / Period (`$1,000` Par) |
| :--- | :--- | :--- | :--- |
| Annual | `1` | `5.00%` | `$50.00` |
| Semiannual | `2` | `2.50%` | `$25.00` |
| Quarterly | `4` | `1.25%` | `$12.50` |
| Monthly | `12` | `0.4167%` | `$4.17` |

### B. Floating-Rate Notes (FRNs)

Floating-rate notes pay interest that changes periodically according to a market reference rate (MRR) plus a fixed margin expressed in basis points (bps).

$$\text{Coupon Rate} = \text{Market Reference Rate (MRR)} + \text{Fixed Margin}$$

- Basis Points (`L1 S19`): `100 bps = 1%`, and `25 bps = 0.25%`.
- Example (`L1 S19`): `4%` MRR + `1%` margin = `5%` coupon (`3.75%` MRR + `1%` = `4.75%`).

Deep guide: [[Floating-Rate-Notes]]

### C. Zero-Coupon Bonds

Zero-coupon bonds pay no periodic interest before maturity — they are issued at a discount and repay the full face value at maturity.

The difference between purchase price and maturity payout represents the investor's return (assuming full repayment).

- Examples (`L1 S21`): `$1,000` face bought at `$500` (`10` years, `$0` coupons) or `$950` (`2` years $\to \$1,000$).

![[_assets/diagrams/fi-01/fi-01-frn-zero-coupon.svg|760]]

Deep guide: [[Zero-Coupon-Bonds]]

---

## 4. Seniority & Contingency Provisions (`L1 S22–25` · `LOS 42.d, 42.f`)

### A. Seniority

Seniority determines the order in which creditors are paid if an issuer goes bankrupt or is liquidated ($A = L + E$, leaving equity $E = A - L$ residual).

- Debt vs. Equity: Debt investors hold priority over equity shareholders and receive contractual coupons rather than discretionary dividends.
- Senior vs. Junior Debt: Senior debt (`B1`) has higher repayment priority than junior (subordinated) debt (`B4`) and carries lower credit risk.

### B. Contingency Provisions

Contingency provisions are special features written into a bond contract granting rights to the issuer or investor under specified conditions.

| Option Type | Who Holds Right & How It Works | Slide Example (`L1 S24–25`) |
| :--- | :--- | :--- |
| Call option | Gives issuer right to repay before maturity | Rates fall $\to$ call at `$1,020` in Year `7` |
| Put option | Gives bondholder right to sell back to issuer | Rates rise (`4% → 7%`) $\to$ put at `$980` (`Yr 6`) |
| Conversion option | Allows holder to convert bond into equity shares | Converts debt into issuer shares per contract |

![[_assets/diagrams/fi-01/fi-01-seniority-options.svg|760]]

Deep guide: [[Contingency-Provisions]]

---

## 5. Yield Measures, Yield Curve & Credit Spreads (`L1 S26–33` · `L2 S3–11`)

### A. Yield Measures & Price–Yield Inverse Relationship

Yield refers to the return an investor expects to earn from a bond based on its price and expected cash flows.

$$\text{Price} \uparrow \;\Longleftrightarrow\; \text{Yield} \downarrow \qquad\qquad \text{Current Yield} = \frac{\text{Annual Coupon}}{\text{Market Price}} \times 100$$

For a fixed-coupon bond, when bond prices increase, yields decrease, and when bond prices decrease, yields increase.

| Scenario (`L1 S26–28` · `L2 S3–6`) | Calculation / Behavior | Outcome |
| :--- | :--- | :--- |
| Par Bond (`$1,000` price, `$50` coupon) | `$50 / $1,000 × 100` | `5.00%` current yield |
| Discount Bond (`$900` price, `$50` coupon) | `$50 / $900 × 100` | `5.56%` current yield |
| Non-Annual Coupons (`L2 S5–6`) | Annualize coupon before dividing (`$25×2` or `$15×4`) | `$60 / $950 = 6.32%` (quarterly) |
| Risk–Yield–Demand Link (`L1 S26`, `L2 S4`) | Lower risk (`Amazon`/`SBI`) lowers required return | Higher price vs. riskier `Suzlon` |

### B. Yield Curve

A yield curve is a graph showing yields of bonds with different maturities for the same issuer or comparable securities.

![[_assets/diagrams/fi-01/fi-01-yield-curves-spread.svg|760]]

| Curve Type | Slope & Comparison | Economic / Market Signal |
| :--- | :--- | :--- |
| Normal Yield Curve | Slopes upward (`long-term > short-term`) | Higher return for longer-term uncertainty |
| Inverted Yield Curve | Slopes downward (`short-term > long-term`) | Slower growth or expected rate cuts (`Int ↓ → GDP ↑`) |
| Flat Yield Curve | Short- and long-term yields similar | Uncertainty about economy or interest rates |

Deep guide: [[Yield-Curve]]

### C. Government Bonds & Credit Spreads

Government bonds are relatively low-credit-risk investments within their domestic markets because governments raise revenue through taxation, yet they are not completely risk-free.

Government bond yields serve as benchmarks to compare yields offered by riskier issuers such as corporations.

$$\text{Credit Spread} = \text{Corporate Bond Yield} - \text{Government Bond Yield}$$

- Definition (`L1 S32` / `L2 S10`): Difference between yields of two comparable-maturity bonds, typically corporate vs. government.
- Example (`L1 S33` / `L2 S11`): `5`-year corporate bond (`6%`) minus `5`-year government bond (`5%`) = `1%` (`100 bps`), compensating for credit default risk.
- Chart Example (`L1 S31` / `L2 S9`): `5`-year BRWA Corp (`3.2%`) minus Government (`2.3%`) = `0.9%` (`90 bps`).

Deep guide: [[Credit-Spread]]

---

## 6. Sources of Repayment & Bond Covenants (`L1 S34–40` · `L2 S12–19` · `LOS 42.b, 42.c`)

### A. Sources of Repayment

The source of repayment is where the bond issuer obtains money to pay interest and principal to bondholders.

| Issuer / Bond Type | Source of Repayment & Key Rule | Slide Example (`L1 S34–36`, `L2 S12–14`) |
| :--- | :--- | :--- |
| Sovereign Government | Tax revenue (some create own currency), low domestic risk | Domestic sovereign debt |
| Local Government | Local taxes or infrastructure/public-service revenue | Revenue from toll roads |
| Corporate Secured | Company cash flows plus legal claim on collateral | Equipment/machine + cash flows |
| Corporate Unsecured | No pledged collateral, relies on company cash flows | General corporate debt |
| Asset-Backed Securities (ABS) | Financial assets held by an SPE (`Ch 16–18 SKIP`) | Mortgages or loan repayments |

### B. Bond Covenants

Bond covenants are legal conditions ("promises") in the bond agreement that the issuer must follow to protect bondholders, who generally have no voting rights.

| Covenant / Clause Type | Purpose & Rule | Examples (`L1 S37–40`, `L2 S15–19`) |
| :--- | :--- | :--- |
| Affirmative Covenants ("Do's") | Actions the issuer must perform | Timely financial reports, intended proceeds use, merger premium redemption |
| Cross-Default | Default on another debt triggers default on this bond | Protects against contagion across debt |
| Pari Passu | Same ranking as specified peer debt obligations | Equal claim tier (e.g., `B1` senior vs. `B5` junior) |
| Negative Covenants ("Don'ts") | Restrict issuer actions that raise credit risk | Asset sales & leasebacks, double-pledging, negative pledge, debt & payout caps |

- Negative Covenant Actions Restricted (`L1 S39` / `L2 S18`): Asset sales and leasebacks, pledging same collateral to multiple issues, negative pledge clause (no priority new secured debt), additional borrowing, and share repurchases/dividends.
- Incurrence Test (`L1 S40` / `L2 S19`): Restrictive actions allowed only if specified financial conditions pass (e.g., `Debt / EBITDA` below threshold).
- Design Balance (`L1 S40` / `L2 S19`): Prevent default-increasing actions without blocking normal responses to changing business conditions or profitable opportunities.

Deep guide: [[Bond-Covenants]]

---

## Supplementary Curriculum Guides & Next Steps

- Next Chapter (Principal Amortization, Sinking Funds, Waterfall & Variable Coupons): [[FI-02-Cash-Flows-and-Types]]
- 1-Page Revision Sheet: [[FI-01-Cheat-Sheet]] · Roadmap: [[CFA-Level-1-Roadmap]]
- Extra Schweser Reading 42 Deep Guides *(not covered in Lecture 1–2 slides)*: [[Bond-Markets-and-Taxation]] · [[Securitization-and-Credit-Enhancement]] · [[Variable-and-Contingent-Coupons]]
