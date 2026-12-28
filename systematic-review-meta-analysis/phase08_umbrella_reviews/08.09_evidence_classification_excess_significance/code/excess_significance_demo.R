# 08.09 — Exact Poisson-binomial demonstration
# Synthetic teaching data only. No real clinical inference is intended.

data_file <- file.path("data", "excess_significance_demo.csv")
if (!file.exists(data_file)) {
  stop("Run this script from the 08.09 module directory.")
}

dat <- read.csv(data_file, stringsAsFactors = FALSE)
required <- c("study_id", "p_value", "power_assumed", "alpha")
if (!all(required %in% names(dat))) stop("Required columns are missing.")
if (anyNA(dat$study_id) || any(trimws(as.character(dat$study_id)) == "")) stop("Missing or blank study_id.")
if (anyDuplicated(dat$study_id)) stop("study_id must be unique.")
if (nrow(dat) < 1L) stop("No studies in the input.")
if (!all(vapply(dat[c("p_value", "power_assumed", "alpha")], is.numeric, logical(1)))) stop("p_value, power_assumed and alpha must be numeric.")
if (any(!is.finite(dat$p_value)) || any(dat$p_value < 0 | dat$p_value > 1)) stop("Invalid p-values.")
if (any(!is.finite(dat$power_assumed)) || any(dat$power_assumed < 0 | dat$power_assumed > 1)) stop("Power must be in [0,1].")
if (length(unique(dat$alpha)) != 1L || !is.finite(dat$alpha[1]) || dat$alpha[1] <= 0 || dat$alpha[1] >= 1) {
  stop("Use one common alpha strictly between 0 and 1.")
}

alpha <- dat$alpha[1]
k <- nrow(dat)
O <- sum(dat$p_value < alpha)
E <- sum(dat$power_assumed)

# Dynamic programming for the Poisson-binomial distribution.
# probs[j+1] = P(exactly j significant studies).
probs <- 1
for (pi in dat$power_assumed) {
  next_probs <- numeric(length(probs) + 1L)
  for (j in seq_along(probs)) {
    next_probs[j] <- next_probs[j] + probs[j] * (1 - pi)
    next_probs[j + 1L] <- next_probs[j + 1L] + probs[j] * pi
  }
  probs <- next_probs
}
if (abs(sum(probs) - 1) > 1e-10) stop("Probability distribution failed normalization.")

# One-sided excess test: probability of O or more significant studies.
p_excess <- if (O == 0L) 1 else sum(probs[(O + 1L):(k + 1L)])

cat("Synthetic data — independence assumed\n")
cat("Studies (k):", k, "\n")
cat("Alpha:", alpha, "\n")
cat("Observed significant studies (O):", O, "\n")
cat("Expected significant studies (E):", round(E, 4), "\n")
cat("Poisson-binomial P(X >= O):", signif(p_excess, 6), "\n")
cat("\nInterpretation: exploratory and conditional on the supplied powers and independence.\n")
cat("A small p-value does not identify publication bias, p-hacking, fraud, or any single cause.\n")

# The supplied power values are assumptions for teaching. In real analyses,
# calculate power from a justified true-effect assumption, study-level SE/sample
# sizes, outcome type, alpha and the correct sampling distribution. Conduct
# sensitivity analyses over plausible true effects. Do not apply this simple
# independent-study calculation to correlated outcomes or overlapping samples.
