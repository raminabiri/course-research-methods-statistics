# P2-M13: Missing evidence and small-study effects
# Synthetic data only; not research evidence.

if (!requireNamespace("metafor", quietly = TRUE)) {
  install.packages("metafor")
}
library(metafor)

dat <- data.frame(
  study = paste0("Study_", 1:12),
  yi = c(-0.55, -0.42, -0.30, -0.25, -0.20, -0.12,
         -0.10, -0.05, 0.02, 0.08, 0.12, 0.18),
  sei = c(0.10, 0.12, 0.13, 0.15, 0.16, 0.18,
          0.20, 0.22, 0.24, 0.27, 0.30, 0.33),
  n_total = c(800, 650, 520, 430, 360, 300,
              250, 210, 180, 150, 120, 100)
)
dat$vi <- dat$sei^2
fit <- rma(yi, vi, data = dat, method = "REML")
summary(fit)

# Funnel plots
funnel(fit, yaxis = "sei", refline = coef(fit),
       xlab = "Log risk ratio", ylab = "Standard error")
funnel(fit, yaxis = "sei", refline = 0,
       level = c(90, 95, 99),
       xlab = "Log risk ratio", ylab = "Standard error")

# Classical Egger test
regtest(fit, model = "lm", predictor = "sei")

# Inverse sample-size predictor; verify method-specific equivalence
# before labelling this implementation as Peters' test.
regtest(fit, model = "rma", predictor = "ninv", ni = dat$n_total)

# Rank correlation test
ranktest(fit)

# Trim-and-Fill: sensitivity analysis only
tf <- trimfill(fit)
summary(tf)
funnel(tf)

# Selection-model syntax demonstration.
# Equal weights mean no selection mechanism is being imposed here.
# Exploratory selection model. Choose the alternative direction,
# p-value cutpoints, and selection mechanism a priori.
# Here "less" reflects the direction of benefit for this synthetic
# log(RR) example; this choice must not be copied blindly.
# sel <- selmodel(
#   fit, type = "stepfun", alternative = "less",
#   steps = c(0.05, 0.10, 0.50, 1)
# )
# summary(sel)

packageVersion("metafor")
sessionInfo()
