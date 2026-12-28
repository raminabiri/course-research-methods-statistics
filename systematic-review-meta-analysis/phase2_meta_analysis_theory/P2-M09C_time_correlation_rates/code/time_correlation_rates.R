# P2-M09C: Time-to-event, correlation, and count/rate effect sizes
# Educational examples only; all data below are simulated.

if (!requireNamespace("metafor", quietly = TRUE)) {
  install.packages("metafor")
}
library(metafor)

# ------------------------------------------------------------------
# 1. Hazard ratio: calculate log(HR), SE, and sampling variance
# ------------------------------------------------------------------
hr_dat <- data.frame(
  study = "Illustrative study",
  HR = 0.72,
  lower = 0.55,
  upper = 0.94
)

hr_dat$yi <- log(hr_dat$HR)
hr_dat$sei <- (log(hr_dat$upper) - log(hr_dat$lower)) / (2 * 1.96)
hr_dat$vi <- hr_dat$sei^2
print(hr_dat)

# If a study reports Cox coefficient beta and its SE directly:
beta <- -0.40
se_beta <- 0.15
HR_from_cox <- exp(beta)
CI_HR_from_cox <- exp(beta + c(-1, 1) * 1.96 * se_beta)
print(c(HR = HR_from_cox, lower = CI_HR_from_cox[1],
        upper = CI_HR_from_cox[2]))

# ------------------------------------------------------------------
# 2. Correlations: Fisher r-to-z using metafor::escalc()
# ------------------------------------------------------------------
cor_dat <- data.frame(
  study = c("Study A", "Study B", "Study C"),
  r = c(0.42, -0.30, 0.50),
  n = c(120, 80, 150)
)

cor_es <- escalc(
  measure = "ZCOR",
  ri = r,
  ni = n,
  data = cor_dat,
  slab = study
)
print(cor_es[, c("study", "r", "n", "yi", "vi")])

# yi is Fisher's z; vi is its sampling variance.
# A pooled model is deliberately not fitted here: model selection and
# dependence/heterogeneity are covered in subsequent modules.

# Back-transform an illustrative Fisher-z estimate:
z_pooled_example <- 0.25
r_pooled_example <- tanh(z_pooled_example)
print(r_pooled_example)

# ------------------------------------------------------------------
# 3. Count/rate outcomes: incidence rate ratio
# ------------------------------------------------------------------
rate_dat <- data.frame(
  study = c("Rate study A", "Rate study B"),
  events_treat = c(42, 12),
  py_treat = c(1200, 400),
  events_control = c(60, 18),
  py_control = c(1100, 600)
)

rate_es <- escalc(
  measure = "IRR",
  x1i = events_treat,
  t1i = py_treat,
  x2i = events_control,
  t2i = py_control,
  data = rate_dat,
  slab = study
)
print(rate_es[, c("study", "events_treat", "py_treat",
                  "events_control", "py_control", "yi", "vi")])

# Verify the first study manually:
manual_log_irr <- log((42 / 1200) / (60 / 1100))
manual_var_log_irr <- 1 / 42 + 1 / 60
manual_se_log_irr <- sqrt(manual_var_log_irr)
manual_ci_irr <- exp(manual_log_irr +
                       c(-1, 1) * 1.96 * manual_se_log_irr)
print(c(log_IRR = manual_log_irr,
        variance = manual_var_log_irr,
        SE = manual_se_log_irr,
        IRR = exp(manual_log_irr),
        lower = manual_ci_irr[1],
        upper = manual_ci_irr[2]))

# ------------------------------------------------------------------
# 4. Generic inverse-variance input for log(HR)
# ------------------------------------------------------------------
# yi = log(HR); vi = SE(log(HR))^2.
# rma() is shown only as an example of a generic input structure.
# The choice between common/fixed and random effects is taught later.
# Do not mix HR, ZCOR, and log(IRR) in the same model.
hr_example <- data.frame(
  study = c("Trial 1", "Trial 2", "Trial 3"),
  HR = c(0.72, 0.81, 0.66),
  lower = c(0.55, 0.63, 0.48),
  upper = c(0.94, 1.04, 0.90)
)
hr_example$yi <- log(hr_example$HR)
hr_example$sei <- (log(hr_example$upper) -
                     log(hr_example$lower)) / (2 * 1.96)
hr_example$vi <- hr_example$sei^2

# Uncomment only after the learner has completed the model-selection module:
# fit_hr <- rma(yi = yi, vi = vi, data = hr_example, method = "REML")
# predict(fit_hr, transf = exp)

# ------------------------------------------------------------------
# 5. Reproducibility checks
# ------------------------------------------------------------------
stopifnot(all(is.finite(hr_dat$yi)))
stopifnot(all(hr_dat$vi > 0))
stopifnot(all(cor_es$vi > 0))
stopifnot(all(rate_es$vi > 0))

cat("Checks passed. These are simulated teaching examples, not clinical evidence.\\n")
