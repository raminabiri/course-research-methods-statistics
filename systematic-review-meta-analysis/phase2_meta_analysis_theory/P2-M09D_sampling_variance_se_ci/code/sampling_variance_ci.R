# P2-M09D: Sampling variance, standard errors, and confidence intervals
# Teaching script. It does not fit a pooled meta-analysis model.

# 1) Recover SE from a symmetric Wald CI for an absolute effect
se_from_ci_absolute <- function(lower, upper, level = 0.95) {
  stopifnot(is.numeric(lower), is.numeric(upper), lower < upper)
  alpha <- 1 - level
  zcrit <- qnorm(1 - alpha / 2)
  (upper - lower) / (2 * zcrit)
}

# 2) Recover SE from a ratio CI on the log scale
se_from_ci_ratio <- function(lower, upper, level = 0.95) {
  stopifnot(lower > 0, upper > lower)
  alpha <- 1 - level
  zcrit <- qnorm(1 - alpha / 2)
  (log(upper) - log(lower)) / (2 * zcrit)
}

# 3) Reconstruct Wald CI for an absolute effect
ci_absolute <- function(estimate, sei, level = 0.95) {
  stopifnot(sei > 0)
  alpha <- 1 - level
  zcrit <- qnorm(1 - alpha / 2)
  c(lower = estimate - zcrit * sei,
    upper = estimate + zcrit * sei)
}

# 4) Reconstruct a ratio CI from log(effect) and its SE
ci_ratio <- function(log_estimate, sei, level = 0.95) {
  stopifnot(sei > 0)
  alpha <- 1 - level
  zcrit <- qnorm(1 - alpha / 2)
  exp(c(lower = log_estimate - zcrit * sei,
        upper = log_estimate + zcrit * sei))
}

# 5) Examples
se_rd <- se_from_ci_absolute(lower = -0.15, upper = -0.01)
se_or <- se_from_ci_ratio(lower = 0.50, upper = 0.98)
ci_md <- ci_absolute(estimate = 2.4, sei = 0.8)
ci_rr <- ci_ratio(log_estimate = log(0.75), sei = 0.11453)

print(se_rd)  # approximately 0.0357
print(se_or)  # approximately 0.1717
print(ci_md)  # approximately 0.832 to 3.968
print(ci_rr)  # approximately 0.60 to 0.94

# 6) Check the variance-SE identity
vi_or <- se_or^2
stopifnot(isTRUE(all.equal(sqrt(vi_or), se_or)))

# 7) Example: calculate effect estimates and sampling variances with metafor
# Binary outcome: log risk ratio and its sampling variance
if (requireNamespace("metafor", quietly = TRUE)) {
  dat_bin <- data.frame(
    ai = c(18, 24), bi = c(132, 136),
    ci = c(30, 35), di = c(120, 125)
  )
  es_rr <- metafor::escalc(
    measure = "RR", ai = ai, bi = bi, ci = ci, di = di,
    data = dat_bin
  )
  print(es_rr[, c("yi", "vi")])
  print(sqrt(es_rr$vi)) # SE on the log(RR) scale

  # Continuous outcome: mean difference and its sampling variance
  dat_md <- data.frame(
    m1i = c(18, 20), sd1i = c(6, 7), n1i = c(40, 45),
    m2i = c(22, 23), sd2i = c(8, 8), n2i = c(40, 45)
  )
  es_md <- metafor::escalc(
    measure = "MD", m1i = m1i, sd1i = sd1i, n1i = n1i,
    m2i = m2i, sd2i = sd2i, n2i = n2i,
    data = dat_md
  )
  print(es_md[, c("yi", "vi")])
  print(sqrt(es_md$vi)) # SE on the mean-difference scale
} else {
  message("Install package 'metafor' to run the escalc examples.")
}

# 8) Extraction warning:
# The functions above assume a symmetric Wald CI.
# Do NOT apply them automatically to bootstrap, exact, profile-likelihood,
# or t-based intervals. For t-based intervals, use the relevant t quantile
# and degrees of freedom when the model and reported interval support it.
# Do not derive a precise SE from a threshold-only report such as P < 0.05.
