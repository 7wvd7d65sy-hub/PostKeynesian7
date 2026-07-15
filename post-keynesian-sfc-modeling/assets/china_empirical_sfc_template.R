# Clear environment
rm(list = ls(all = TRUE))

# Clear plots
if (!is.null(dev.list())) dev.off()

#############################
# Read calibration data
#############################
# Calibration <- read.csv("data/calibration.csv", stringsAsFactors = FALSE)

#####################################
# Time periods and number of scenarios
#####################################
T <- 40
Scenarios <- 3

#################################
# Symbols of endogenous variables
#################################
Symbols <- c(
  "Y", "C", "G", "I", "YD",
  "Vh", "D", "Lh", "Lf", "B",
  "CAR", "LEVh", "LEVf", "Pi", "Pc",
  "dD", "dLh", "dLf", "check_redundant"
)

##########
# Equations
##########
Equations <- function(t) {
  # Prices
  Pc[t] <<- Pc[t - 1] * (1 + Pi[t])

  # Households
  YD[t] <<- Y[t] - Th[t]
  C[t] <<- alpha1 * YD[t] + alpha2 * Vh[t - 1]
  Lh[t] <<- Lh[t - 1] + dLh[t]
  LEVh[t] <<- Lh[t] / YD[t]

  # Firms
  I[t] <<- i0 + i1 * Y[t - 1]
  dLf[t] <<- I[t] - FP[t] # Firms loans borrowing (vertical balancing)
  Lf[t] <<- Lf[t - 1] + dLf[t]
  LEVf[t] <<- Lf[t] / max(Y[t], 1e-9)

  # Banks
  dD[t] <<- dLh[t] + dLf[t] # Banks deposits issued (row balancing)
  D[t] <<- D[t - 1] + dD[t]

  # Government
  G[t] <<- G[t - 1] * (1 + gG)
  B[t] <<- B[t - 1] + G[t] - Th[t] # Government bonds issuing

  CAR[t] <<- OFb[t] / max(Lh[t] + Lf[t], 1e-9)

  # Output
  Y[t] <<- C[t] + I[t] + G[t]

  # Redundant equation check
  check_redundant[t] <<- dD[t] - dLh[t] - dLf[t] # Redundant equation
}

##############################
# Parameters and initial values
##############################
Parameters_InitialValues <- function() {
  alpha1 <<- 0.70
  alpha2 <<- 0.05
  i0 <<- 10
  i1 <<- 0.10
  gG <<- 0.03

  for (v in 1:length(Symbols)) {
    assign(noquote(paste(Symbols[v])), vector(length = T), envir = .GlobalEnv)
  }

  Th <<- vector(length = T)
  FP <<- vector(length = T)
  OFb <<- vector(length = T)

  Y[1] <<- 100
  C[1] <<- 60
  G[1] <<- 20
  I[1] <<- 20
  YD[1] <<- 80
  Vh[1] <<- 200
  D[1] <<- 100
  Lh[1] <<- 40
  Lf[1] <<- 80
  B[1] <<- 100
  Pc[1] <<- 1
  Pi[1] <<- 0.02
  Th[1] <<- 20
  FP[1] <<- 15
  OFb[1] <<- 20
}

###############################
# Scenario parameter functions
###############################
Parameters_baseline <- function() {
  fiscal_shock <<- 0
}

Parameters_household_subsidy <- function() {
  fiscal_shock <<- 5
}

Parameters_firm_subsidy <- function() {
  fiscal_shock <<- 5
}

################
# Run the model
################
for (j in 1:Scenarios) {
  Parameters_InitialValues()
  if (j == 1) Parameters_baseline()
  if (j == 2) Parameters_household_subsidy()
  if (j == 3) Parameters_firm_subsidy()

  for (i in 2:T) {
    Th[i] <- 0.20 * Y[i - 1]
    FP[i] <- 0.15 * Y[i - 1]
    OFb[i] <- OFb[i - 1]
    Pi[i] <- Pi[i - 1]
    dLh[i] <- ifelse(j == 2, fiscal_shock, 0)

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

########################
# Stock-flow consistency
########################
print(max(abs(Table1$check_redundant), na.rm = TRUE))

##############
# Plot results
##############
ChartDeviation <- function(variable, label) {
  plot(Table2[, variable] / Table1[, variable] - 1,
       type = "l", lwd = 1.7, xlab = "Period", ylab = label)
  abline(h = 0, lty = 2)
}

ChartDeviation("C", "Consumption deviation from baseline")
