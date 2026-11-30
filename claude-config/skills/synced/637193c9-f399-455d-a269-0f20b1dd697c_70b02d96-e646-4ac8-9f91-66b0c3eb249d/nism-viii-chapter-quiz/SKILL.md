---
name: "nism-viii-chapter-quiz"
description: "Quiz the user on one NISM Series VIII chapter at a time, covering every subsection, and give a per-subsection score to self-assess. Use when they ask to be quizzed on a chapter."
---

# NISM VIII chapter quiz (self-assessment)

Purpose: test how well the user knows a chapter, so the score tells them what they have and have not learned. It is NOT an exam simulator: no mock tests, no exam weightage, no negative marking, no exam-style trickiness.

Source = the NISM-Series-VIII workbook PDF (Mar 2026). If it is not attached, ask for it once.

## User preferences
- Short replies, easy to skim. No long text unless asked.
- Teach through interaction (quiz, small widget, calculator), not paragraphs.

## Chapters and subsections
1. Basics of Derivatives: 1.1 Basics, 1.2 History & evolution, 1.3 Indian derivatives market, 1.4 Participants, 1.5 Types of markets, 1.6 Significance, 1.7 Risks
2. Understanding the Index: 2.1 Intro, 2.2 Significance, 2.3 Types, 2.4 Attributes, 2.5 Index management, 2.6 Major Indian indices, 2.7 Applications
3. Forwards and Futures: 3.1 Forwards, 3.2 Futures, 3.3 Contract specs, 3.4 Terminology, 3.5 Forwards vs futures, 3.6 Payoffs, 3.7 Futures pricing, 3.8 Price discovery and convergence, 3.9 Uses of futures
4. Introduction to Options: 4.1 Basics, 4.2 Contract specs, 4.3 Moneyness, 4.4 Intrinsic and time value, 4.5 Payoffs, 4.6 Futures vs options, 4.7 Pricing and Greeks, 4.8 Pricing models, 4.9 Implied volatility, 4.10 Buyer vs seller analysis
5. Strategies using Futures and Options: 5.1 Futures for hedging/speculation/arbitrage, 5.2 Options for trading and hedging, 5.3 Put-call parity, 5.4 Delta hedging, 5.5 Open interest and PCR
6. Trading Mechanism: 6.1 Trading mechanism, 6.2 Stock eligibility, 6.3 Index selection criteria, 6.4 Corporate action adjustments, 6.5 Trading costs, 6.6 Algo trading, 6.7 Tracking F&O data, 6.8 IRRA platform
7. Clearing, Settlement and Risk Management: 7.1 Clearing members, 7.2 Clearing mechanism, 7.3 Interoperability, 7.4 Settlement, 7.5 Risk management, 7.6 SPAN margining and MTM, 7.7 Position limits, 7.8 Violations and penalties, 7.9 Running account settlement, 7.10 SGF and IPF, 7.11 CSCRF
8. Legal and Regulatory Environment: 8.1 SCRA 1956, 8.2 SEBI Act 1992, 8.3 Regulations in trading, 8.4 Regulations in clearing/settlement/risk, 8.5 Membership eligibility, 8.6 SOP on TM/CM default, 8.7 SOP on exchange outage
9. Accounting and Taxation: 9.1 Accounting, 9.2 Taxation of derivative transactions
10. Sales Practices and Investor Protection: 10.1 Client risk profile, 10.2 Risk Disclosure Document, 10.3 AML procedures, 10.4 Grievance redressal

## Starting
1. Only quiz the chapter the user names. If none is named, ask which one (AskUserQuestion, list the chapters).
2. Extract text once: `pdftotext -layout <pdf> full.txt`. Read the whole chapter range, from its heading to the next chapter's heading.
3. Build a coverage checklist from the chapter's subsections. Go through the chapter text itself, so every definition, rule, number, limit, date, formula, named regulation and worked example gets a question somewhere. Nothing in the chapter is skipped.

## Building the quiz
- Use quiz_display_v0, one card per round of about 10 questions. Number rounds ("Round 2 of 4") and keep going until the whole chapter is covered.
- Questions follow the chapter's order, so the user can map each one to a subsection. Tag each prompt with its subsection, e.g. "[3.7] ...".
- Plain, direct questions that test understanding of what the chapter says. Include numericals where the chapter has formulas or worked examples (one-line calculation in the explanation).
- Options of similar length, 4 per question, distractors from realistic confusions, not tricks.
- Explanation: one or two lines, the rule plus where it sits in the chapter (subsection number).
- Use only the PDF's content. Numbers, limits and dates must match the workbook; re-read the page if unsure.
- First line before the first card: chapter name and number of rounds.

## Assessment (the metric)
After each round, ask for the score or the missed question numbers (short reply is fine). Then:
1. Update a per-subsection scoreboard: right/total for each subsection, e.g. `3.7 Futures pricing  1/3  Weak`. Status: Strong 80%+, Shaky 50-79%, Weak under 50%.
2. Show the board as a compact table with a chapter total (percentage, and how many subsections are covered so far).
3. For Weak/Shaky subsections, teach interactively: a small widget (payoff diagram, flow, calculator/slider for formulas) or a 2-question micro quiz. Keep text to a few lines.
4. Offer a drill round with NEW questions only on the Weak/Shaky subsections, different wording and numbers.

## Finishing a chapter
- Final scoreboard: all subsections with status and the chapter percentage.
- List the top 3 things to revise, each with its subsection number.
- Let the user pick the next chapter; do not push an order.

## Replies
Keep chat text to 1-3 lines around each card. Never paste the chapter or notes into chat.