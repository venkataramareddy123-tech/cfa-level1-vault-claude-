---
topic: Fixed-Income Cash Flows and Types
subject: Fixed Income
chapter: Lecture 02 + Lecture 03 (Ch 2)
sources:
  - PW FIN-X CFA L1 Fixed Income Lecture 02 (Slides 20–43)
  - PW FIN-X CFA L1 Fixed Income Lecture 03 (Slides 3–37)
status: complete
los_verified: false
curriculum_ref: Schweser 2020 R42–R47
tags:
  - study-note
  - fixed-income
---

# FI-02: Fixed-Income Cash Flows and Types

> [!info] Source & Exam Context
> - Covered: Lecture 02 Ch 2 (`Slides 20–43`) and Lecture 03 Ch 2 (`Slides 3–37`).
> - Bridges: Ch 1 in [[FI-01-Instrument-Features]] · Ch 3 in [[FI-03-Issuance-and-Trading]].
> - Video (`L2 S42` / `L3 S44`): [Detailed Chapter One Shot (YouTube)](https://youtu.be/GyNYwtp7cDg?si=y2LYBfzBQ9kzSzON)

![[_assets/diagrams/fi-02/fi-02-overview-map.svg|760]]

---

## 1. Bullet vs. Amortizing Principal Structures (`L2 S20–31`)

### A. Bullet Structure (`L2 S20–21`)

In a bullet bond, the entire principal (par value) is repaid in one lump sum at maturity.

Periodic payments during the bond's life are coupons, representing interest only with zero principal reduction.

![[_assets/diagrams/fi-02/fi-02-amortization-schedules.svg|760]]

> [!example]- 5-Year Bullet Schedule (`$1,000` Face, `5%` Coupon, `5` Yrs = `$50/yr` — `L2 S20–21`)
> | Year | Coupon Payment | Principal Remaining |
> | :--- | :--- | :--- |
> | 1 | `$50` | `$1,000` |
> | 2 | `$50` | `$1,000` |
> | 3 | `$50` | `$1,000` |
> | 4 | `$50` | `$1,000` |
> | 5 | `$1,050` | `$0` |

### B. Fully Amortizing Loan / Bond (`L2 S22–27`)

An amortizing loan includes both interest and principal in each periodic payment, shrinking principal over time.

A fully amortizing loan repays 100% of principal by the final payment (examples: home loans and auto loans).

- Interest Share (`L2 S27`): The interest portion decreases every period as balance falls.
- Principal Share (`L2 S27`): The principal repayment portion increases every period.
- Total Payment (`L2 S27`): Total periodic payment remains constant across all periods.

| Year 1 Breakdown (`L2 S25`) | Amount (`$1,000` Par, `5%`) | Formula / Check |
| :--- | :--- | :--- |
| Opening Principal | `$1,000.00` | Initial loan balance |
| Interest Paid | `$50.00` | `5% × $1,000` |
| Constant Payment | `$230.97` | Level annual installment |
| Principal Repaid | `$180.97` | `$230.97 − $50.00` |
| Closing Balance | `$819.03` | `$1,000 − $180.97` |

> [!example]- 5-Year Fully Amortizing Schedule (`$1,000`, `5%`, `5` Yrs — `L2 S23–24`)
> Year 5 `$230.98` absorbs `$0.01` rounding. See [[Amortizing-and-Sinking-Fund-Bonds]] for `BA II Plus` steps.
>
> | Year | Annual Payment | Principal Remaining |
> | :--- | :--- | :--- |
> | 1 | `$230.97` | `$819.03` |
> | 2 | `$230.97` | `$629.01` |
> | 3 | `$230.97` | `$429.49` |
> | 4 | `$230.97` | `$219.99` |
> | 5 | `$230.98` | `$0` |

### C. Partially Amortizing Bond & Structure Comparison (`L2 S28–31`)

In a partially amortizing bond, some principal repays gradually while a remaining portion stays until maturity.

The remaining balance repays at maturity via a final lump sum called a Balloon Payment.

| Principal Structure (`L2 S31`) | Principal Repayment Pattern | Final Payment (`Yr N`) |
| :--- | :--- | :--- |
| Bullet Structure | No principal repaid during life | Entire principal paid at maturity |
| Fully Amortizing Structure | Principal repaid gradually over life | Balance hits `$0` after last payment |
| Partially Amortizing Structure | Principal repaid gradually over life | Remaining principal paid as balloon |

> [!example]- 5-Year Partially Amortizing Schedule (`$200` Balloon — `L2 S28–30`)
> Regular annual payment = `$194.78`. Year 5 total (`$394.78`) adds the `$200` balloon.
>
> | Year | Regular Payment | Final Principal Outstanding |
> | :--- | :--- | :--- |
> | 1 | `$194.78` | `$855.22` |
> | 2 | `$194.78` | `$703.20` |
> | 3 | `$194.78` | `$543.58` |
> | 4 | `$194.78` | `$375.98` |
> | 5 | `$394.78` | `$0` |

Deep guide (incl. `BA II Plus`, `2ND AMORT`, Serial vs. Term): [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 2. Sinking Fund Provision & Reinvestment Risk (`L2 S32–34`)

A sinking fund provision requires the issuer to retire a portion of principal periodically during the bond's life.

The bond trustee redeems a preset share from bondholders, sometimes randomly (`$300M`, `20y`, `$20M/yr` from Yr `6`).

![[_assets/diagrams/fi-02/fi-02-sinking-fund-reinvestment.svg|760]]

| Aspect (`L2 S32–34`) | Sinking Fund Impact | Key Mechanism |
| :--- | :--- | :--- |
| Advantages | Cuts debt balance and credit risk | Reduces lump-sum default pressure at maturity |
| Disadvantages | Creates reinvestment risk via early return | Forces reinvestment at lower yields |

Reinvestment risk is the risk of receiving cash flows earlier than expected and failing to earn the original yield.

- Example (`L2 S34`): Investor earns `8%`, early call at `5%` forces lower reinvestment.

Deep guide (incl. open-market buybacks & horizon trade-off): [[Amortizing-and-Sinking-Fund-Bonds]]

---

## 3. Waterfall Structure (`L2 S35–36`)

Waterfall structures appear in ABS and MBS deals, splitting securities into tranches with ranked seniority and repayment priority.

![[_assets/diagrams/fi-02/fi-02-waterfall-tranches.svg|760]]

| Tranche (`L2 S35–36`) | Priority Tier | Principal & Loss Rule |
| :--- | :--- | :--- |
| Senior Tranche | Highest priority | Receives principal repayments first |
| Mezzanine Tranche | Middle priority | Waits for Senior principal completion |
| Junior Tranche | Lowest priority | Paid last, absorbs initial defaults |

Key Mechanics (`L2 S36`): Principal goes sequentially to senior tranches first until repaid, while interest can pay all tranches simultaneously.

Deep guide: [[Securitization-and-Credit-Enhancement]]

---

## 4. Variable, Special & Index-Linked Coupons (`L2 S37–41` · `L3 S3–8, S11`)

### A. Floating-Rate Notes (FRNs / Floaters) (`L2 S37–39`)

Floating-rate notes pay periodic interest tied to current market rates, resetting via a market reference rate.

![[_assets/diagrams/fi-02/fi-02-variable-coupons.svg|760]]

$$\text{Coupon Rate} = \text{Market Reference Rate (MRR)} + \text{Credit Spread}$$

- Market Reference Rate: Benchmark rate used to compute the floating coupon.
- Credit Spread: Fixed margin over MRR compensating investors for credit risk.
- Basis Points: `1 bp = 0.01%`, `25 bps = 0.25%`, `100 bps = 1%`.

> [!example]- FRN Quarterly Numerical Example (`L2 S39`)
> Annualized MRR = `2.30%`, Credit Spread = `0.75%` (`75 bps`), Quarterly Pay, `$1,000` Par:
>
> - Annual Coupon Rate: `2.30% + 0.75% = 3.05%` (`$30.50/yr`).
> - Quarterly Coupon Rate: `3.05% / 4 = 0.7625%`.
> - Quarterly Coupon Payment: `0.7625% × $1,000 = $7.625` per quarter.

Deep guide (Caps, Floors, Inverse Floaters, QM vs. DM): [[Floating-Rate-Notes]]

### B. Step-Up & Credit-Linked Coupon Structures (`L2 S40–41`)

| Coupon Structure | How Rate Adjusts | Slide Example (`L2 S40–41`) |
| :--- | :--- | :--- |
| Step-Up Coupon Bonds | Increases on preset schedule | `Y1–2: 4%`, `Y3–4: 5%`, `Y5: 6%` |
| Leveraged Loan Trigger | Spread rises on leverage breach | `MRR + 2.5%` → `3.0%` (`Debt/EBITDA > 3`) |
| Credit-Linked Notes / Bonds | Rises on downgrade, drops on upgrade | Protects yield but raises issuer stress |

- Step-Up Purpose (`L2 S40`): Delivers rising coupons and helps protect against rising rates.

### C. PIK, Green & Deferred Coupon Bonds (`L3 S3–5, S11`)

![[_assets/diagrams/fi-02/fi-02-special-coupons-zcb.svg|760]]

Payment-in-Kind (PIK) bonds let issuers make coupon payments by increasing outstanding principal instead of paying cash — paying interest with additional debt (`$100 debt ↑`).

- Why Issue PIK (`L3 S4`): Issuers may have limited cash flows.
- High Debt (`L3 S4`): Issuers may already carry high debt levels.
- Cash Preservation (`L3 S4`): Issuers want to preserve cash for business operations.

Green bonds finance environmentally friendly projects, including renewable energy, pollution control, and carbon emission reduction (`L3 S5`).

Some green bonds link coupon structures to environmental targets: if the company misses its `CO2` reduction target, its coupon rate increases.

In deferred coupon bonds, regular coupons do not begin immediately after issuance, aiding companies expecting cash flows in the future (`L3 S11`).

Power plant application (`L3 S11`): A project needs substantial investment and generates `$0` revenue during `Yrs 1–3` construction, paying coupons in `Yrs 4–10` once operational.

| Special Coupon (`L3 S3–5, S11`) | Core Mechanism | Slide Example |
| :--- | :--- | :--- |
| PIK Bond | Interest adds to principal, `$0` cash | `$1,000` at `10%` → `$1,100` principal |
| Green Bond | Funds eco projects or target-linked rate | Missed `CO2` goal raises coupon |
| Deferred Coupon | Initial zero-pay phase (`Yrs 1–3`) | Power plant pays `Yrs 4–10` after build |

### D. Index-Linked Bonds (`L3 S6–8`)

Index-linked bonds link coupon payments or principal values to a specified published index.

Inflation-linked bonds are the most common type, protecting investors against inflation (example: US Treasury Inflation-Protected Securities, `TIPS`).

| Structure (`L3 S7–8`) | What Adjusts With Inflation | Deflation / Principal Rule | Slide Calculation (`5%` Base) |
| :--- | :--- | :--- | :--- |
| Interest-Indexed Bonds | Coupon rate adjusts (`5% → 5.5%`) | Principal unchanged (`not protected`) | Pays `$55/yr`, `$1,000` at maturity |
| Capital-Indexed (US TIPS) | Principal adjusts (`inflation ↑`, `deflation ↓`) | Rate stays `5%`, `MIN $1,000` deflation floor | `$1,050 × 5% = $52.50`, `$1,050` par |

Deep guide (incl. R42 vs. R43 CLN, Indexed-Annuity, SLBs): [[Variable-and-Contingent-Coupons]]

---

## 5. Zero-Coupon Bonds (`L3 S9–10`)

Zero-coupon bonds make no periodic interest payments and pay a single par value payment at maturity.

They are generally issued or traded below par, so investor return equals the difference between purchase price and maturity value (`$950 → $1,000 = $50` implied interest).

| Zero-Coupon Feature (`L3 S9–10`) | Rule / Motivation | Slide Example |
| :--- | :--- | :--- |
| Return Mechanism | Single par payout at maturity | Buy `$800`, receive `$1,000` (`$200` gain) |
| Reinvestment Risk | Zero periodic coupons to reinvest | Avoids `8% → 5%` reinvestment drop |
| Goal Matching | Locks exact future target amount | Funds known future lump-sum need |

Deep guide (incl. semiannual pricing, pull-to-par & BA II Plus): [[Zero-Coupon-Bonds]]

---

## 6. Contingency Provisions & Embedded Options (`L3 S12–25`)

A contingency provision is a contractual condition allowing a specific action when a specified event occurs (`L3 S12`).

In bonds, these provisions are embedded options — integral parts of the bond contract rather than separate securities.

![[_assets/diagrams/fi-02/fi-02-embedded-options.svg|760]]

| Embedded Option Category (`L3 S12–13`) | Who Benefits | Slide Comparison (`Normal = $1,000 @ 7%`) |
| :--- | :--- | :--- |
| Issuer's Option (`Callable Bond`) | Bond issuer (`refinance R ↓`) | Lower price (`$950`), higher yield (`8%`) |
| Bondholder's Option (`Putable Bond`) | Bond investor (`reinvest R ↑`) | Higher price (`$1,050`), lower yield (`6%`) |
| Bondholder's Option (`Convertible`) | Bond investor (`equity upside`) | Higher price (`$1,050`), lower yield |

### A. Callable Bonds (`L3 S14–18`)

A callable bond gives the issuer the right, but not the obligation, to redeem the bond before maturity at a predetermined Call Price.

When market interest rates decline (`6% → 4%`), the issuer redeems higher-rate bonds and issues new debt at lower rates to cut borrowing costs.

- Call Protection (`L3 S17`): Lockout period when issuer cannot redeem early (`5` years).
- First Call Date (`L3 S17`): First date issuer may redeem (`June 1, 2027`).
- Call Period (`L3 S17`): Window when issuer may exercise the call option.

> [!example]- Call Schedule & Call Risk Example (`6%`, `20`-Yr Bond Issued at Par `June 1, 2022` — `L3 S16–18`)
> | Call Window | Redemption Price | Rule / Impact |
> | :--- | :--- | :--- |
> | `Jun 2022 – Jun 2027` | Non-callable (`5` yrs) | Call protection (`lockout`) period |
> | After `Jun 1, 2027` | `102%` of par (`$1,020`) | First call date, caps market price |
> | After `Jun 1, 2030` | `101%` of par (`$1,010`) | Declining call premium |
> | After `Jun 1, 2032` | `100%` of par (`$1,000`) | Callable at par |

Call Risk (`L3 S18`): Bondholders face uncertain redemption timing and must reinvest early principal at lower rates when interest rates fall (`8% → 5%`).

Investor Impact (`L3 S18`): Callable bonds offer higher yields, trade at lower prices than straight bonds, and face a market value ceiling at the call price (`$1,020`).

### B. Putable Bonds (`L3 S19–20`)

A putable bond gives the bondholder the right to sell the bond back to the issuer at a predetermined price when market conditions turn unfavorable.

$$\text{Value of Putable Bond} = \text{Value of Straight Bond} + \text{Value of Put Option}$$

- Rate Rise (`L3 S19`): Investor puts when market interest rates rise (`8% → 12%`).
- Price Floor (`L3 S19`): Put triggers below put price (`$900 < $980` floor).
- Credit Drop (`L3 S19`): Investor puts if the issuer's credit quality deteriorates.

Because the put benefits the bondholder (`$1,000` straight + `$50` put = `$1,050`), putable bonds trade at higher prices and lower yields than straight bonds (`L3 S20`).

### C. Convertible Bonds, Warrants & CoCos (`L3 S21–25`)

Convertible bonds let bondholders exchange bonds for a specified number of issuer common shares, letting investors choose conversion when share prices rise.

$$\text{Conversion Ratio} = \frac{\text{Par Value of Bond}}{\text{Conversion Price}} \qquad\qquad \text{Conversion Value} = \text{Conversion Ratio} \times \text{Current Share Price}$$

| Hybrid / Equity Feature (`L3 S21–25`) | Core Rule | Slide Example |
| :--- | :--- | :--- |
| Conversion Price (`S22`) | Predetermined price to convert into common shares | `$40` conversion price |
| Conversion Ratio (`S22`) | Shares received per bond upon conversion | `$1,000 / $40 = 25` shares (`25 to 1`) |
| Conversion Value (`S23`) | Current market value of shares received | `25 × $50 = $1,250` vs. keeping bond |
| Warrants (`S24`) | Right to buy shares at set price | `$40` exercise vs. `$50` share = `$10` gain |
| Contingent Convertibles (`CoCos`, `S25`) | Auto debt-to-equity conversion on trigger | Bank equity `<` regulatory limit |

- Warrants (`L3 S24`): Attached to straight bonds to attract buyers, yielding `$10/share` before costs.
- Warrant Exercise (`L3 S24`): Exercised only when profitable (`$1,500 ✓ vs. $700 ✗`).
- Bank CoCos (`L3 S25`): Banks maintain minimum equity capital via auto share conversion.

Deep guide (incl. YTC/YTW, Make-Whole Call, Styles & BA II Plus): [[Contingency-Provisions]]

---

## 7. Global Markets, Ownership Form & Sukuk (`L3 S26–33`)

![[_assets/diagrams/fi-02/fi-02-global-markets-tax.svg|760]]

Global bonds are classified by issuer domicile, trading market, currency, and ownership registration.

| Bond Category (`L3 S26–32`) | Issuer & Market Location | Currency & Regulation | Slide Example |
| :--- | :--- | :--- | :--- |
| Domestic Bonds | Same country issuer and market | Local currency and rules | Indian firm issues `INR` in India |
| Foreign Bonds | Foreign issuer in host market | Host currency and rules | UK firm issues `USD` in US |
| Eurobonds | Outside any single country | Any currency, less regulation | China firm `JPY` in UK (`Euroyen`) |
| Global Bonds | `>= 1` domestic + Eurobond market | Broad multi-market investor access | Trades across multiple regions |

- Eurobond Rule (`L3 S28`): Eurobonds need NOT use euros or be issued in Europe.
- Eurobond Names (`L3 S29`): Eurodollar (`USD`), Euroyen (`JPY`), or `NZD`/`INR` outside home jurisdiction.
- International Bonds (`L3 S32`): Foreign, Eurobonds, and global bonds span multiple countries.

Bearer bonds leave ownership unrecorded by the issuer so the physical holder is treated as owner, whereas registered bonds record ownership and pay interest and principal to registered owners (`L3 S31`).

Sukuk bonds comply with Islamic law (`Sharia`), restricting interest payments and fund uses while paying rent or permitted asset-related returns linked to underlying assets (`L3 S33`).

---

## 8. Taxation of Bond Income (`L3 S34–37`)

Bond income is taxed differently across three categories: interest income, capital gains or losses, and original issue discount (`L3 S34`).

| Tax Category (`L3 S34–37`) | How Tax Applies | Slide Example |
| :--- | :--- | :--- |
| Interest Income (`S34`) | Periodic coupon payments | Standard coupon income |
| US Municipal Bonds (`S35`) | Certain munis exempt from federal tax | Also exempt in state of issue |
| Capital Gains / Losses (`S36`) | Pre-maturity sale profit or loss | `$950 → $1,000` (`+$50`) or `$900` (`-$50`) |
| Original Issue Discount (`OID`) | Discount between issue price and par | Issued `$900`, matures `$1,000` (`3` yrs) |
| Premium Bonds (`S37`) | Issued above par (`$1,050` vs. `$1,000`) | `$50` premium, `$100` annual coupon |

Pre-maturity sales generate capital gains or losses (`Yr 1: $50` coupon interest plus `$20` gain at `$970`) taxed differently from ordinary interest (`L3 S36`).

In certain tax jurisdictions, a portion of the `$50` issue premium on a `$1,050` bond can reduce taxable coupon interest income (`L3 S37`).

Deep guide (incl. dual-currency & annual OID tax step-up): [[Bond-Markets-and-Taxation]]

---

## Supplementary Curriculum Guides & Next Steps

- Chapter Links: [[FI-01-Instrument-Features]] · [[FI-03-Issuance-and-Trading]] · [[FI-02-Cheat-Sheet]] · [[CFA-Level-1-Roadmap]]
- Concept Guides: [[Amortizing-and-Sinking-Fund-Bonds]] · [[Floating-Rate-Notes]] · [[Zero-Coupon-Bonds]] · [[Contingency-Provisions]]
- Markets, Coupons & Tax: [[Variable-and-Contingent-Coupons]] · [[Bond-Markets-and-Taxation]] · [[Securitization-and-Credit-Enhancement]]
