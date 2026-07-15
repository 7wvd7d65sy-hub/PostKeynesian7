# Mandatory Intake Questions

Use this reference before building, formalizing, documenting, or simulating any SFC model.

## Rule

Before drafting matrices, LaTeX, equations, or R code, cover every intake category in this file. If the user already provided an answer, treat it as known and do not ask again. If a missing answer is low risk, state a clear default assumption and proceed. If it affects sectors, assets, closure, data, calibration, or code format, ask before proceeding.

Ask in the user's language. If the user is writing in Chinese, ask the intake questions in Chinese.

## Minimum First-Turn Intake

When the request is broad, ask these five questions first:

1. What is the research question or model theme?
2. Is the model China-focused? Which institutions or policy features must be represented?
3. What output do you need: compact LaTeX modeling tables, R simulation code, or both?
4. Which sectors and assets must be included?
5. Which policy scenarios, shocks, and key indicators should be simulated or reported?

## Full Intake Checklist

Cover these categories before producing the final model or simulation:

1. Research purpose: topic, core mechanism, intended contribution, and whether this is a teaching model, thesis model, article model, or policy simulation.
2. Institutional setting: country or region, China-specific institutions, fiscal-monetary-financial arrangements, local government role, banking structure, external sector, and green/transition policy if relevant.
3. Deliverable form: LaTeX model document, compiled PDF, matrix CSV files, R simulation script, figures/tables, or a combined research artifact.
4. Sector decomposition: households, firms, banks, government, central bank, local governments, external sector, financial investors, energy/green sectors, or other sector splits.
5. Asset and liability scope: deposits, loans, bonds, reserves, cash, equities, fixed capital, net worth, local-government debt, household credit, green credit, or other required instruments.
6. Accounting matrices: balance-sheet matrix, transactions-flow matrix, revaluation matrix, current/capital/financial accounts, and sign convention.
7. Behavioral equations: consumption, investment, pricing, wage, tax, credit demand, bank lending, portfolio choice, monetary policy, fiscal policy, expectations, default or risk blocks.
8. Closure: residual variable, dropped redundant equation, endogenous/exogenous split, price/output closure, policy rule, and whether credit is demand-led or constrained.
9. Data and calibration: data availability, historical period, frequency, base year, parameter source, empirical paper/code to emulate, and whether synthetic defaults are allowed.
10. Scenarios and shocks: baseline, fiscal expansion, monetary policy, green credit, household credit, local-government debt, energy transition, external shock, or custom scenario design.
11. Simulation settings: horizon, number of scenarios, iteration count, convergence tolerance, table format, chart variables, and smoke-test requirements.
12. Output indicators: GDP/output, consumption, investment, debt ratios, leverage, government deficit, bank balance sheet, emissions/green variables, financial stability indicators, and distributional variables.

## China Empirical Simulation Additions

For China-oriented empirical simulations, also ask:

1. Which local paper/code style in `PAPERS/CHINA/实证` should be followed? If the user has no preference, use `Modelling the green transition of the Chinese Economy.R` for empirical article-style code and `A private sector model_exercise.R` for small teaching examples.
2. Is real calibration data provided? If not, should the R code run with synthetic placeholder values or stop until real data are supplied?
3. What historical period, frequency, and base year should be used?
4. How many scenarios are needed, and which one is the baseline?
5. Which tables and plots should match the referenced paper style?

## LaTeX Modeling Additions

For LaTeX model documents, also ask:

1. Should the output be a standalone compilable `.tex` file, a compiled PDF, or both?
2. Which language should be used? Default to Chinese when the user writes in Chinese.
3. Should matrices also be exported as CSV files for row/column checking?
4. Should the modeling document keep the default compact four-section format: balance-sheet matrix, transactions-flow matrix, behavioral equations, and variable table? If the user says no, ask which additional sections to include.

## R Simulation Additions

For R simulation code, also ask:

1. Should the code run immediately with synthetic defaults if data are unavailable, or require real calibration files?
2. Should the script prioritize strict replication of the local empirical paper style or simpler readability?
3. Which variables need consistency checks printed at the end?
4. Should figures show levels, deviations from baseline, or both?

## Proceeding With Defaults

If the user asks to proceed without answering every question, use conservative defaults:

1. Use a minimal sector structure that still represents the mechanism.
2. Include only assets needed by the stated mechanism.
3. Use endogenous-money closure for bank credit models unless the user specifies a credit constraint.
4. Use annual frequency and 40 periods for synthetic teaching simulations.
5. State every assumption explicitly before delivering the model or code.
