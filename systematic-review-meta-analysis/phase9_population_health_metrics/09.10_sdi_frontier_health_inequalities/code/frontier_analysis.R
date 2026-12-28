# Module 09.10 — Synthetic teaching data only
# Inputs: health spending and health workforce
# Desirable output: HALE
# This is a pedagogical example, not a replication of IHME frontier methods.

if (!requireNamespace("Benchmarking", quietly = TRUE) ||
    !requireNamespace("frontier", quietly = TRUE)) {
  stop("Install packages: install.packages(c('Benchmarking','frontier'))")
}

d <- data.frame(
  country = paste0("C", 1:12),
  spending = c(500,650,700,800,900,1100,1200,1300,1450,1550,1700,1900),
  workforce = c(18,20,21,22,24,25,27,26,29,30,31,33),
  hale = c(61,64,65,68,69,70,72,71,74,73,75,76)
)

required <- c("spending", "workforce", "hale")
if (!all(required %in% names(d))) stop("Missing required variables.")
if (any(!is.finite(as.matrix(d[required])))) stop("Inputs and output must be finite.")
if (any(as.matrix(d[required]) <= 0)) stop("Log inputs/output must be positive.")
if (nrow(d) < 4) stop("Too few decision-making units for this example.")

# Input-oriented VRS DEA:
# X contains both resource inputs; Y contains only the desirable health output.
dea_fit <- Benchmarking::dea(
  X = as.matrix(d[c("spending", "workforce")]),
  Y = as.matrix(d["hale"]),
  RTS = "vrs",
  ORIENTATION = "in"
)
d$dea_efficiency <- as.numeric(Benchmarking::eff(dea_fit))
if (any(d$dea_efficiency < -1e-8 | d$dea_efficiency > 1 + 1e-6, na.rm = TRUE)) {
  warning("Check the package's score convention and model convergence.")
}

# Cobb-Douglas stochastic production frontier with matching input/output roles.
sfa_fit <- frontier::sfa(
  log(hale) ~ log(spending) + log(workforce),
  data = d
)
print(summary(sfa_fit))
print(d)

# Do not interpret these synthetic scores as real country rankings.
# For real work, justify DMUs, sample size, input/output selection, CRS/VRS,
# orientation, outliers, functional form, error distribution and sensitivity.
