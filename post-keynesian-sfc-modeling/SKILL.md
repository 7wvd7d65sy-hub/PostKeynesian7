---
name: post-keynesian-sfc-modeling
description: Build, formalize, simulate, debug, and explain post-Keynesian stock-flow consistent (SFC) macroeconomic models. Use when the user asks about Godley-Lavoie SFC modeling, balance-sheet matrices, transactions-flow matrices, behavioral equations, LaTeX model documentation, R simulation code, Chinese empirical SFC research formats, China macro policy simulation, fiscal-monetary-financial interactions, endogenous money, banks, central banks, climate/green finance SFC models, local-government debt, household credit, or converting an economic narrative into model structure, equations, tables, code, or documentation.
---

# Post-Keynesian SFC Modeling

Use this skill in two linked modes:

1. **Modeling mode**: formalize an SFC model and produce a compact LaTeX-ready model document containing only the balance-sheet matrix, transactions-flow matrix, behavioral equations, and variable table unless the user explicitly requests more.
2. **Simulation mode**: produce R simulation code in the empirical style used by `D:\SFC模型建模\PAPERS\CHINA\实证`, with explicit scenarios, calibration blocks, equation functions, iterative solution loops, row/vertical balancing comments, consistency checks, and plots.

## Mode Selection

- Use **modeling mode** when the user asks to build, formalize, explain, or write matrices/equations for a topic.
- Use **simulation mode** when the user asks for R code, empirical simulation, calibration, policy scenarios, impulse responses, or code following Chinese SFC papers.
- Use both modes when the user asks for a complete research artifact: first build the model document, then generate R code that implements the same identities, behavior, and closure.

## Required Reference Routing

- Read `references/intake-questions.md` before asking follow-up questions or starting any SFC model construction, LaTeX documentation, or R simulation.
- Read `references/modeling-latex.md` before creating LaTeX model documents, matrices, or equation writeups.
- Read `references/simulation-r.md` before writing R simulation code.
- Read `references/china-empirical-style.md` when the topic is China macro policy, household consumption/credit, local-government debt, green finance, climate transition, financial safety, leverage, or when the user asks to follow the `CHINA/实证` format.
- Read `references/modeling-checklist.md` when designing a model from scratch or auditing an accounting inconsistency.
- Use `scripts/check_sfc_matrix.py` for CSV balance-sheet or transactions-flow matrices that should sum to zero.

## Mandatory Intake

Before creating a model, formal matrix, LaTeX document, or R simulation, use `references/intake-questions.md`.

- Ask the minimum first-turn intake questions when the user's request is broad.
- If the user already supplied an answer, record it as known and do not ask again.
- Do not generate final matrices, LaTeX, equations, or R code until the required intake categories are known, inferable, or explicitly set as assumptions.
- For risky missing information affecting sectors, assets, closure, calibration, scenario design, or output format, ask before proceeding.
- Ask in the user's language; for Chinese conversations, ask the intake questions in Chinese.

## Core Workflow

1. Complete the mandatory intake questions or state explicit default assumptions.
2. Identify the research question, time unit, institutional setting, sectors, and assets.
3. Build the balance-sheet matrix first.
4. Build the transactions-flow matrix and, if needed, a revaluation matrix.
5. Derive accounting identities before behavioral equations.
6. Specify behavioral equations and the variable table. Keep policy rules, closure notes, consistency checks, and interpretation out of the modeling deliverable unless the user explicitly asks for them.
7. For modeling deliverables, write a LaTeX document and compile it when requested or useful.
8. For simulation deliverables, write R code using the required empirical structure, then run a smoke test when feasible.
9. Report consistency checks: row sums, column sums, stock updates, redundant equation residuals, and key policy indicators.

## Modeling Standards

- Use Godley-Lavoie signs: sources of funds are positive, uses of funds are negative, and every transaction has counterpart entries.
- Every financial asset must be another sector's liability; real assets close through net worth.
- Keep government budget constraints as accounting identities, not solvency assumptions.
- Treat banks and central banks as distinct sectors when credit, deposits, reserves, interest-rate policy, bond purchases, or liquidity support matter.
- Default to endogenous money in bank models: loans create deposits unless a clearly stated credit, capital, liquidity, or policy constraint blocks lending.
- State timing conventions: beginning-of-period stocks, within-period flows, end-of-period stocks.
- Identify the equation dropped as redundant.

## Output Contract

For modeling deliverables, provide only:

- Balance-sheet matrix.
- Transactions-flow matrix.
- Behavioral equations.
- Variable table with each variable marked as endogenous or exogenous and numbered within its group, e.g. `E01`, `E02`, `X01`, `X02`.

Do not include separate sections for research question, institutional background, sector list, asset list, revaluation matrix, accounting identities, policy rules, closure, consistency checks, scenarios, or interpretation unless the user explicitly requests those sections.

## Matrix CSV Convention

Checker-friendly CSV files use a first column called `item` and remaining columns as sector/account entries:

```csv
item,households,firms,banks,government,central_bank
consumption,-C,+C,0,0,0
wages,+WB,-WB,0,0,0
taxes,-T,0,0,+T,0
```

Run:

```bash
python scripts/check_sfc_matrix.py path/to/matrix.csv --rows --cols
```
