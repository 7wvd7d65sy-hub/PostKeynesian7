# Chinese Empirical SFC Style

Use this reference for China-focused SFC modeling and simulation.

## Local Corpus

Primary simulation/code references:

- `D:\SFC模型建模\PAPERS\CHINA\实证\Example\A private sector model_exercise.R`
- `D:\SFC模型建模\PAPERS\CHINA\实证\经验研究论文\Modelling the green transition of the Chinese Economy.R`

Primary method notes:

- `D:\SFC模型建模\notes\中国SFC研究范式学习笔记.md`
- `D:\SFC模型建模\notes\中国SFC建模范式规则卡片.md`
- `D:\SFC模型建模\notes\PAPERS_CHINA_论文索引.md`

## Default Research Logic

Start from a Chinese policy problem, then build the SFC model:

1. Policy problem.
2. Chinese institutional decomposition.
3. Asset/liability and flow-of-funds structure.
4. Data/calibration source.
5. Baseline path.
6. Policy scenarios.
7. Transmission mechanism.
8. Risk and sustainability indicators.

## Default Sector Templates

### Five-sector template

Use for household consumption, fiscal policy, credit, leverage, and bank risk:

- Households.
- Firms.
- Government.
- Commercial banks.
- Central bank.

### Six-sector local-government debt template

Use for local debt, debt swaps, central-local fiscal relations, and bond monetization:

- Households.
- Firms.
- Central government.
- Local government.
- Commercial banks.
- Central bank.

### Green transition template

Use for carbon tax, green support factor, green credit, stranded assets, and climate transition risk:

- Households.
- High-carbon firms.
- Low-carbon or renewable-energy firms.
- Government.
- Commercial banks.
- Central bank.

Add rest of world when external trade, FDI, dollar assets, foreign reserves, or international monetary hierarchy matters.

## Chinese Policy Scenario Library

Fiscal:

- Government purchases.
- Household subsidy.
- Firm subsidy.
- Tax reduction.
- Policy duration.
- Debt repayment rate.

Financing:

- Debt financing.
- Money financing.
- Commercial-bank bond purchase.
- Central-bank bond purchase.
- Local-government debt swapped into central-government bonds.

Financial regulation:

- Capital adequacy ratio.
- Reserve requirement.
- Liquidity ratio.
- Green support factor.
- Loan spread or credit ceiling.

Green transition:

- Carbon tax.
- Green fiscal spending.
- Green credit support.
- High-carbon asset price shock.
- Energy price shock.

## Required Indicators

Macro:

- GDP/real output.
- Consumption and consumption rate.
- Investment.
- Inflation.
- Employment/unemployment.

Fiscal:

- Deficit ratio.
- Government debt ratio.
- Interest burden.
- Fiscal sustainability.

Financial:

- Household leverage.
- Firm leverage.
- Bank capital adequacy.
- Bank liquidity ratio.
- Non-performing loans/default rate.
- Credit growth and financing gap.

Green:

- Emissions.
- Energy intensity.
- Green investment.
- High-carbon exposure.
- Renewable output.

## Empirical Paper Conventions

If the paper has appendices, read them before writing code. Appendices often contain:

- Complete equation list.
- Parameter calibration table.
- Closure validation.
- Scenario plots.

When generating R code, follow `simulation-r.md` exactly. Use the paper/code style:

- `Symbols <- c(...)` for all endogenous variables.
- `Equations <- function(t)` for equations.
- `Parameters_InitialValues <- function()` for calibration.
- One function per scenario.
- `for (iterations in 1:300)` or a user-specified iteration count.
- `Table1`, `Table2`, ... for scenario outputs.
- Comments marking `row balancing`, `vertical balancing`, and `redundant equation`.

## Modeling Warnings

- Do not treat a fiscal policy shock as a pure multiplier; track who receives spending/subsidy and who holds the resulting financial asset.
- Do not merge central and local government when local debt is the research question.
- Do not omit bank capital, liquidity, or NPL indicators in financial-safety topics.
- Do not model green policy without a real-sector transition channel and a bank-risk channel.
- Do not ignore China-specific data accounting: national balance sheet, flow-of-funds accounts, PBOC balance sheet, fiscal accounts, and industry input-output data.
