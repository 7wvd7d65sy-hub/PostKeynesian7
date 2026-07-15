# Post-Keynesian SFC Modeling Checklist

## 1. Problem Framing

- State the research question in one sentence.
- Specify the time unit and accounting period.
- Identify whether the model is for exposition, calibration, empirical simulation, policy experiments, or code implementation.
- Decide which institutional features are essential: government debt, central-bank operations, commercial banking, open economy, inventories, capital accumulation, inflation, distribution, or financial fragility.

## 2. Sectors and Accounts

Common minimal sectors:

- Households
- Firms
- Banks
- Government
- Central bank
- Rest of world

Split sectors when behavior differs. For example, split households into workers and rentiers when distribution or portfolio income matters; split firms into productive and financial firms when leverage and asset prices matter.

## 3. Assets and Liabilities

Typical assets:

- Money/deposits
- Cash/reserves
- Treasury bills or bonds
- Loans
- Equities
- Physical capital
- Inventories
- Foreign assets

For each financial instrument, identify issuer, holder, interest/dividend rule, price rule, and stock-flow update. Every financial asset has a matching liability. Physical capital and inventories are real assets with no counterparty liability.

## 4. Balance Sheet Matrix

Build the balance sheet before the transactions-flow matrix.

Checks:

- Each financial asset row sums to zero.
- Net worth closes each sector column.
- Real assets appear as positive assets for their owners and are balanced by net worth, not by another sector liability.
- Government bills or bonds are liabilities of government and assets of their holders.
- Bank loans are assets of banks and liabilities of borrowers.
- Deposits are liabilities of banks and assets of deposit holders.
- Central-bank reserves are assets of banks and liabilities of the central bank.

## 5. Transactions-Flow Matrix

Use a transactions-flow matrix to record current and capital-account flows.

Checks:

- Each transaction row sums to zero.
- Each sector/account column sums to zero after saving, investment, accumulation, and financing entries.
- Interest payments have both payer and receiver entries.
- Taxes and transfers are mirrored between private sectors and government.
- Loan creation changes both loans and deposits if the institutional setup uses bank-created deposits.
- Government deficit has matching bill issuance, money issuance, reserve change, or other financing entry.
- Open-economy imports, exports, income flows, and foreign asset accumulation are mirrored with the rest-of-world sector.

## 6. Behavioral Equations

Separate accounting identities from behavior.

Common post-Keynesian behavioral blocks:

- Consumption: disposable income plus wealth effects.
- Investment: accelerator, expected demand, profitability, leverage, or animal spirits.
- Pricing: mark-up over unit labor costs.
- Wages: bargaining, employment, inflation aspiration, or distributional conflict.
- Portfolio choice: wealth allocation across money, bills, equities, and foreign assets.
- Banking: credit demand, loan supply/accommodation, capital adequacy, interest spread.
- Government: spending rule, tax rule, debt issuance, interest payments.
- Central bank: interest-rate rule, reserve accommodation, bond purchases, or balance-sheet target.
- External sector: imports as income-dependent, exports as exogenous or foreign-demand dependent, exchange-rate rule if needed.

## 7. Timing

State whether stocks are measured at beginning or end of period. A safe convention is:

- Begin with lagged stocks.
- Compute income, spending, financing flows during the period.
- Update stocks at the end of the period.

Use lagged stocks in interest income unless the model explicitly uses average stocks.

## 8. Closure and Equation Count

Checks:

- List endogenous variables.
- List exogenous variables and policy instruments.
- Count independent equations.
- Identify redundant equations implied by accounting identities.
- Ensure every stock has an update equation.
- Ensure every price, quantity, and interest rate that affects behavior is either solved or exogenous.

## 9. Steady State and Simulation

For a baseline:

- Choose parameter values that keep propensities, rates, and shares within plausible bounds.
- Solve for a stationary or balanced-growth state where stock-flow ratios are stable.
- Verify row and column sums at every simulated period.
- Verify stocks update exactly from flows.
- Run simple shocks before complex policy experiments.

## 10. Output Format

When presenting a model, provide:

- Economic intuition
- Sector and asset lists
- Balance sheet matrix
- Transactions-flow matrix
- Accounting identities
- Behavioral equations
- Parameter and exogenous-variable table
- Simulation or solution algorithm
- Consistency checks
- Interpretation of baseline and shock results
