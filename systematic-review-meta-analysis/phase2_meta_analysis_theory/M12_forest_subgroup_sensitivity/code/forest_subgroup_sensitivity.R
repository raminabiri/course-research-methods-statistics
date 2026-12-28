# P2-M12: Forest plots, subgroup analysis, sensitivity analysis
# Synthetic data for teaching only; not research evidence.

if (!requireNamespace("metafor", quietly = TRUE)) {
  install.packages("metafor")
}
library(metafor)

dat <- data.frame(
  study = c("A", "B", "C", "D", "E", "F"),
  method = c("Culture", "Culture", "Molecular",
             "Molecular", "Culture", "Molecular"),
  center = c("General", "General", "Referral",
             "Referral", "General", "Referral"),
  rob = c("Low", "Low", "High", "High", "Low", "High"),
  yi = c(-0.40, -0.25, -0.05, 0.10, -0.35, 0.05),
  sei = c(0.12, 0.15, 0.10, 0.13, 0.20, 0.18)
)
dat$vi <- dat$sei^2

# Primary random-effects model
fit <- rma(
  yi = yi, vi = vi, data = dat,
  method = "REML", test = "knha"
)
summary(fit)

# Forest plot: yi is log(RR), so the null line is zero.
forest(
  fit, slab = dat$study,
  xlab = "Log risk ratio",
  refline = 0, header = TRUE
)

# Model weights
weights(fit)

# Study-level subgroup/meta-regression model.
# With only six studies this is illustrative, not inferentially reliable.
fit_sub <- rma(
  yi, vi,
  mods = ~ factor(method),
  data = dat,
  method = "REML",
  test = "knha"
)
summary(fit_sub)

# Leave-one-out analysis and influence diagnostics
leave1out(fit)
inf <- influence(fit)
print(inf)
plot(inf)

# Sensitivity analysis restricted to studies at low risk of bias.
# This does not imply automatic exclusion from the primary analysis.
fit_low_rob <- rma(
  yi, vi,
  data = subset(dat, rob == "Low"),
  method = "REML",
  test = "knha"
)
summary(fit_low_rob)

# Record software versions for reproducibility
packageVersion("metafor")
sessionInfo()
