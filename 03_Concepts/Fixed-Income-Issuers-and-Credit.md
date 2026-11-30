---
topic: Fixed-Income Issuers, Markets & Credit Risk
subject: Fixed Income
status: active
los_verified: false
curriculum_ref: Schweser 2020 R43, R46, R47
sources:
  - SchweserNotes 2020 Book 4 — Reading 43 (pp.249–258, 260–263), Reading 46 (pp.316–317), Reading 47 (pp.337–349)
  - PW FIN-X Fixed Income Lecture 01, Lecture 02 & Lecture 03 (Slides 38–43)
tags:
  - concept
  - fixed-income
  - issuers
  - credit-risk
---

# Fixed-Income Issuers, Markets & Credit Risk

> [!abstract] Core Idea
> Fixed-income issuers range from tax-backed sovereigns to structured SPEs. Global classifications, rating thresholds, issuance channels, and credit hierarchy drive yields and liquidity.

![[_assets/diagrams/fi-03/fi-03-overview-map.svg|760]]

---

## 1. Market Classification, Issuers & Ratings (`LOS 43.a, 43.e, 43.f, 47.d` & `L3 S38–43`)

| Issuer Category | Repayment & Backing | Credit & Benchmark Role |
| :--- | :--- | :--- |
| Sovereign (Local Currency) | Taxation + own currency printing | Benchmark yields (`on-the-run` most liquid) |
| Sovereign (Foreign Currency) | Tax revenue converted via FX | Lower rating than local-currency debt |
| Non-Sovereign (Muni/State) | Local taxes or project fees | Higher yield than sovereign debt |
| Quasi-Government (GSE) | Implicit or explicit state support | Marginally higher yield than sovereigns |
| Supranational (Multilateral) | Member nations (`World Bank`, `IMF`) | High credit quality, liquid large issues |

| Rating & Market Dimension (`L3 S38–43`, `R43`, `R47`) | Rule / Threshold | Curriculum & Market Detail |
| :--- | :--- | :--- |
| Investment-Grade | S&P/Fitch `AAA–BBB-` · Moody's `Aaa–Baa3` | Lower default risk, wider institutional demand |
| High-Yield (`Junk / Speculative`) | S&P/Fitch `BB+` or below · Moody's `Ba1` or below | Often backed by collateral (`secured bonds`) |
| Fallen Angels (`L3 S43`) | Downgraded from IG to High-Yield | Triggered by deteriorating credit quality |
| Developed vs. Emerging (`R43 p.249`) | Financial corps + govts vs. nonfinancial corps | Emerging markets carry higher yields |

> [!info] Curriculum Era Note: Original Maturity & Classification (`L3 S38, S42` vs. `Schweser 2020 R43`)
> Lecture 03 (`S38`) includes `ESG Features` among its six market classifications, and (`S42`) classifies original maturity as Short-Term (`< 1y` money market), Intermediate-Term (`1–10y`), and Long-Term (`> 10y`). Schweser 2020 (`R43 p.255`) instead defines corporate maturities as `<= 5y` short, `5–12y` medium, and `> 12y` long (`<= 1y` remains money market).

---

## 2. Primary Issuance, Secondary OTC & Corporate Funding (`LOS 43.c, 43.d, 43.g, 43.i, 43.j`)

| Market / Funding Type | Mechanism | Key Exam Rule |
| :--- | :--- | :--- |
| Underwritten vs. Best Efforts | Bank buys issue vs. commission sale | Underwriter assumes unsold inventory risk |
| Auction & Shelf Registration | Gov single-price auction / master filing | Shelf cuts disclosure for sound issuers |
| Secondary Market (`OTC`) | Dealer bid–ask quotes (`10–12 bps` liquid) | Gov `T+1`/cash · Corp `T+2` or `T+3` |
| Bank Debt & Commercial Paper | Bilateral/syndicated loans · `<=270d` US CP | Rollover risk requires bank backup lines |
| Serial vs. Term Bonds | Staggered vs. single maturity date | Serial holders know exact redemption date |

| Repo Feature (`LOS 43.j`) | Mechanism | Rate / Margin Rule |
| :--- | :--- | :--- |
| Repo Rate | Annualized sale vs. buyback yield | Lower for shorter term or top collateral |
| Repo Margin (Haircut) | Collateral value minus cash loaned | Protects lender if collateral value drops |

---

## 3. Investment Horizon & Credit Analysis Foundations (`LOS 46.k, 47.a–f`)

| Horizon / Risk Trade-Off (`R46 p.317`) | Dominant Risk | Intuition |
| :--- | :--- | :--- |
| Short Investment Horizon | Market price risk $>$ reinvestment risk | Sold before coupons compound (`rate ↑ hurts`) |
| Hold-to-Maturity / Long Horizon | Reinvestment risk $>$ market price risk | Par paid at maturity (`rate ↓ hurts`) |

| Credit / Terminology Concept | Rule (`R42, R43, R47`) | Reference |
| :--- | :--- | :--- |
| Expected Loss | $\text{Default Prob} \times \text{Loss Severity}$ | Core credit risk driver |
| Four Cs (`R47`) | Capacity, Collateral, Covenants, Character | [[Bond-Covenants]] |
| Notching (`R47`) | Subordinated issue rated below issuer | `Bond 4` vs. `Bond 1` |
| `R42` vs. `R43` CLN | `R42` changes coupon · `R43` cuts par | [[Variable-and-Contingent-Coupons]] |

---

## 4. Self-Check Recall

> [!question]- Q1: In which primary market transaction does an investment bank sell bonds on a commission basis?
> - A. Single-price auction
> - B. Best-efforts offering
> - C. Underwritten offering
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`Quiz 43.1 Q3`) — In best-efforts deals, banks sell on commission without guaranteeing purchase of the full issue.

> [!question]- Q2: Bonds issued by the World Bank are best classified as:
> - A. Quasi-government bonds
> - B. Global bonds
> - C. Supranational bonds
>
> > [!success]- Answer & Breakdown
> > Correct Answer: C (`Quiz 43.1 Q6`) — Multilateral institutions operating across borders (World Bank, IMF) issue supranational bonds.

> [!question]- Q3: Which issuer type is the largest by total bond value outstanding in emerging markets?
> - A. Financial corporations
> - B. Nonfinancial corporations
> - C. Sovereign governments
>
> > [!success]- Answer & Breakdown
> > Correct Answer: B (`R43 p.249`) — Financial corporations and governments lead developed markets, whereas nonfinancial corporations lead emerging markets.

## Appears In
- [[FI-01-Instrument-Features]] · [[FI-03-Issuance-and-Trading]] · [[FI-01-Cheat-Sheet]] · [[FI-03-Cheat-Sheet]] · [[Credit-Spread]] · [[CFA-Level-1-Roadmap]]
