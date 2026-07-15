# Modeling Mode: Compact LaTeX SFC Documents

Use this reference when creating the modeling half of the skill: a compact formal SFC model document that can be compiled with local TeX Live.

Before writing the document, complete the mandatory intake process in `references/intake-questions.md`, especially the LaTeX modeling additions.

## Purpose

Create a LaTeX document for a specific topic containing only:

1. Balance-sheet matrix.
2. Transactions-flow matrix.
3. Behavioral equations.
4. Variable table.

Do not retain separate sections for research question, institutional setting, sector list, asset list, revaluation matrix, accounting identities, policy rules, closure, parameter/data table, consistency checks, baseline scenarios, or interpretation unless the user explicitly asks for them.

## Tooling

Prefer local TeX Live:

```powershell
latexmk -xelatex -interaction=nonstopmode -halt-on-error model.tex
```

Use `xelatex`/`latexmk -xelatex` for Chinese text. Use `pdflatex` only for English-only output.

Recommended packages and wide-table helper:

```tex
\documentclass[UTF8]{ctexart}
\usepackage{amsmath,amssymb,booktabs,array,longtable,geometry,pdflscape}
\usepackage{hyperref}
\geometry{margin=2.5cm}

\newenvironment{WideTable}{%
  \begin{landscape}
  \scriptsize
  \setlength{\tabcolsep}{3pt}
  \renewcommand{\arraystretch}{1.08}
}{%
  \end{landscape}
}
```

## Modeling Sequence

1. Start from the economic narrative and choose the minimal institutional template.
2. Identify sectors and assets for internal use, but do not write separate sector or asset sections unless requested.
3. Write the balance-sheet matrix first; confirm all financial rows close.
4. Write the transactions-flow matrix; include current, capital, and financial accounts as needed.
5. Add behavioral equations after the two accounting matrices.
6. Add a variable table mapping each symbol to its endogenous/exogenous status and ordinal number, Chinese name, sector/account location, type, and source or calibration note.

## Required LaTeX Sections

Use this section order unless the user requests another format:

```tex
\section{资产负债表}
\section{交易流量表}
\section{行为方程}
\section{变量表}
```

Omit all other sections by default.

## Matrix Style

For small matrices, use `array` or `tabular`. For large matrices, use `longtable`.

When a table is likely to be wider than the portrait page, automatically wrap it in `WideTable` so that it is placed on a landscape page. Do this without asking the user.

Example:

```tex
\begin{WideTable}
\begin{longtable}{lrrrrr}
\caption{资产负债表}\label{tab:balance-sheet}\\
\toprule
项目 & 家庭 & 企业 & 银行 & 政府 & 央行 \\
\midrule
存款 & $+Th$ & 0 & $-Ts$ & 0 & 0 \\
贷款 & $-Lh$ & $-Lf$ & $+Ls$ & 0 & 0 \\
净资产 & $-Vh$ & $-Vf$ & 0 & $-Vg$ & 0 \\
\bottomrule
\end{longtable}
\end{WideTable}
```

## Equation Style

Group equations by block:

- Output and income.
- Household consumption/portfolio.
- Firms production/investment/pricing.
- Banks credit, liquidity, capital, rates.
- Government budget.
- Central bank balance sheet and policy.
- External sector if any.

Define every symbol on first use. Use lag notation consistently, e.g. `X_{t-1}`.

## Variable Table

Always include a variable table after the behavioral equations. Columns should be:

- Symbol.
- Endogenous/exogenous number.
- Chinese name.
- Sector/account.
- Type: stock, flow, price, rate, parameter, or policy variable.
- Source/calibration note.

Every variable must be explicitly marked as endogenous or exogenous. Number endogenous variables as `E01`, `E02`, ... and exogenous variables as `X01`, `X02`, ... in the order they appear in the model. Do not leave grouped symbols unnumbered; if several variables appear in one row, list each variable's number in the same order, e.g. `$Th,Tf,Tr,Tlg$` with `E07,E08,E09,E10`.

For China-focused work, use the variable naming style of the two Yao Dongmin SFC papers when applicable: `Cons`, `Invest`, `Gov`, `Tax`, `Taxh`, `Taxf`, `WB`, `YD`, `Th`, `Ts`, `Lh`, `Lf`, `Bs`, `Bb`, `Srd`, `Srs`, `Rld`, `Rls`, `Vh`, `Vf`, `Vg`, `Def`, `DefGov`, and `DefTrm`. Extend this style for new sectors, e.g. `Lr` for developer loans and `Tr` for developer deposits.
