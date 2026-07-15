# Simulation Mode: R Code in Chinese Empirical SFC Style

Use this reference before writing R simulation code. The required style follows the local empirical examples in:

- `D:\SFC模型建模\PAPERS\CHINA\实证\Example\A private sector model_exercise.R`
- `D:\SFC模型建模\PAPERS\CHINA\实证\经验研究论文\Modelling the green transition of the Chinese Economy.R`

Before writing code, complete the mandatory intake process in `references/intake-questions.md`, especially the China empirical simulation additions and R simulation additions.

## Required File Structure

Write R files in this order:

1. Clear environment and plots.
2. Load/read calibration data.
3. Set time periods and number of scenarios.
4. Define symbols of endogenous variables.
5. Define `Equations <- function(t)` for model equations.
6. Define `Parameters_InitialValues <- function()` for parameters and initial values.
7. Define scenario parameter functions.
8. Allocate vectors/matrices for all endogenous variables.
9. Run the model by scenario and period with inner iterations.
10. Save scenario results into `Table1`, `Table2`, ...
11. Define chart functions.
12. Plot levels and deviations from baseline.
13. Report consistency checks.

## Header Template

```r
# Clear environment
rm(list = ls(all = TRUE))

# Clear plots
if (!is.null(dev.list())) dev.off()

# Set working directory only if the user asks. Prefer relative paths.
```

## Calibration Block

Use local files when provided. Avoid hard-coded remote URLs unless the user requests them.

```r
# Read calibration data
Calibration <- read.csv("data/calibration.csv", stringsAsFactors = FALSE)

#####################################
# Time periods and number of scenarios
#####################################
T <- 40
Scenarios <- 3
```

## Symbols Block

Use one central vector for endogenous variables:

```r
#################################
# Symbols of endogenous variables
#################################
Symbols <- c(
  "Y", "y", "C", "c", "G", "I",
  "YD", "Vh", "D", "Lh", "Lf",
  "Bb", "Hb", "CAR", "LEVf",
  "Pi", "Pc"
)
```

## Equation Function Style

Use a single equation function with superassignment `<<-`, matching the empirical code style:

```r
##########
# Equations
##########
Equations <- function(t) {
  # Prices
  Pc[t] <<- Pc[t - 1] * (1 + Pi[t])

  # Households
  YD[t] <<- W[t] + INTdh[t] + TRh[t] - Th[t]
  C[t] <<- c0 + c1 * YD[t] + c2 * Vh[t - 1]

  # Firms
  Y[t] <<- C[t] + G[t] + I[t]
  dLf[t] <<- -NFIf[t] + dDf[t] - dBf[t]  # Firms loans borrowing (vertical balancing)

  # Banks
  dD[t] <<- dDh[t] + dDf[t] + dDg[t]     # Banks deposits issued (row balancing)

  # Government
  dBg[t] <<- G[t] + INTbg[t] - Tg[t]     # Government bonds issuing
}
```

Keep comments such as `row balancing`, `vertical balancing`, and `redundant equation` where the code closes an accounting identity.

## Parameters and Initial Values

Use a function:

```r
Parameters_InitialValues <- function() {
  alpha1 <<- 0.70
  alpha2 <<- 0.10
  tau_h <<- 0.12
  r_policy <<- 0.025

  Y[1] <<- as.numeric(Calibration[1, "Y"])
  D[1] <<- as.numeric(Calibration[1, "D"])
  Lh[1] <<- as.numeric(Calibration[1, "Lh"])
}
```

## Scenario Functions

Use one function per scenario. Scenario 1 is baseline.

```r
Parameters_baseline <- function() {
  epsilon_fiscal <<- 0
}

Parameters_household_subsidy <- function() {
  epsilon_fiscal <<- 1
  subsidy_target <<- "households"
}

Parameters_green_credit <- function() {
  epsilon_green <<- 1
  green_support_factor <<- 0.75
}
```

## Vector Allocation

Match the empirical code style:

```r
for (v in 1:length(Symbols)) {
  assign(noquote(paste(Symbols[v])), vector(length = T))
}
```

For teaching examples with multiple scenarios in matrices, use:

```r
Y <- matrix(data = 0, nrow = Scenarios, ncol = T)
```

Choose one style and keep it consistent.

## Run Loop

Empirical style:

```r
for (j in 1:Scenarios) {
  Parameters_InitialValues()

  if (j == 1) Parameters_baseline()
  if (j == 2) Parameters_household_subsidy()
  if (j == 3) Parameters_green_credit()

  for (iterations in 1:300) {
    Equations(t = 1)
  }

  for (i in 2:T) {
    for (iterations in 1:300) {
      Equations(t = i)
    }
  }

  matrixname <- paste("Table", j, sep = "")
  values <- setNames(data.frame(matrix(ncol = length(Symbols), nrow = T)), Symbols)
  for (v in 1:length(Symbols)) {
    values[, v] <- eval(parse(text = paste(noquote(Symbols[v]))))
  }
  assign(matrixname, round(values, 4))
}
```

## Consistency Checks

Always include a check block:

```r
########################
# Stock-flow consistency
########################
check_deposits <- max(abs(Table1$dD - (Table1$dDh + Table1$dDf + Table1$dDg)), na.rm = TRUE)
check_banks <- max(abs(Table1$bank_assets - Table1$bank_liabilities), na.rm = TRUE)
print(c(check_deposits = check_deposits, check_banks = check_banks))
```

For teaching examples, include redundant equations such as:

```r
dD - dL  # Redundant equation
```

## Plotting Style

Define reusable chart functions, then plot levels and deviations:

```r
ChartDeviation <- function(variable, label, min, max, legend_position = "topright") {
  plot(Table2[, variable] / Table1[, variable] - 1,
       type = "l", lwd = 1.7, ylab = label, ylim = c(min, max),
       xlab = "Year", xaxt = "n")
  abline(h = 0, lty = 2)
}
```

## Required Output in Final Answer

When delivering R code, state:

- Which local paper/code style was followed.
- Where the R file was written.
- Whether the code was executed.
- Key consistency-check values.
- Any missing data/calibration placeholders.

## Do Not

- Do not write unstructured one-off R scripts for empirical SFC tasks.
- Do not omit scenario functions.
- Do not hide accounting residuals.
- Do not solve accounting identities by unexplained fudge factors.
- Do not use remote calibration data when a local file is available.
