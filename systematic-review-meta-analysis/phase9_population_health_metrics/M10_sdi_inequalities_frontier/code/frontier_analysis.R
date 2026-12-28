# Phase 9.10 — synthetic teaching data only
if (!requireNamespace("Benchmarking", quietly=TRUE) ||
    !requireNamespace("frontier", quietly=TRUE)) {
  stop("Install packages: install.packages(c('Benchmarking','frontier'))")
}
d <- data.frame(
  country = paste0("C", 1:12),
  spending = c(500,650,700,800,900,1100,1200,1300,1450,1550,1700,1900),
  hale = c(61,64,65,68,69,70,72,71,74,73,75,76),
  workforce = c(18,20,21,22,24,25,27,26,29,30,31,33)
)
# Output-oriented DEA under variable returns to scale
dea_fit <- Benchmarking::dea(
  X = as.matrix(d["spending"]),
  Y = as.matrix(d[c("hale","workforce")]),
  RTS = "vrs", ORIENTATION = "out"
)
d$dea_score <- as.numeric(Benchmarking::eff(dea_fit))
print(d)

# Introductory Cobb-Douglas stochastic frontier syntax
sfa_fit <- frontier::sfa(log(hale) ~ log(spending) + log(workforce), data=d)
print(summary(sfa_fit))
# Do not interpret these synthetic scores as real country rankings.
# Real analysis requires justified inputs/outputs, diagnostics and sensitivity tests.