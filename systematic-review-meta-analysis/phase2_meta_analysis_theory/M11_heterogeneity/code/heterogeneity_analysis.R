# P2-M11: Heterogeneity in meta-analysis
# Synthetic teaching data only.

if (!requireNamespace("metafor", quietly = TRUE)) {
  install.packages("metafor")
}
library(metafor)

dat <- data.frame(
  study = c("A", "B", "C", "D", "E", "F"),
  yi = c(0.10, 0.25, 0.55, -0.05, 0.40, 0.80),
  sei = c(0.10, 0.12, 0.15, 0.11, 0.14, 0.18)
)

# rma() requires sampling variance (vi), not standard error (sei).
dat$vi <- dat$sei^2

# DL reproduces the worked teaching example.
# Select and justify the primary estimator before real data analysis.
fit_dl <- rma(yi, vi, data=dat, method="DL", test="z")
summary(fit_dl)
confint(fit_dl)
predict(fit_dl, digits=4)
forest(fit_dl, slab=dat$study)

# Sensitivity analyses using alternative tau-squared estimators.
fit_reml <- rma(yi, vi, data=dat, method="REML", test="knha")
fit_pm <- rma(yi, vi, data=dat, method="PM", test="knha")
summary(fit_reml)
predict(fit_reml, digits=4)
summary(fit_pm)
predict(fit_pm, digits=4)

heterogeneity_summary <- data.frame(
  estimator = c("DL", "REML", "PM"),
  tau2 = c(fit_dl$tau2, fit_reml$tau2, fit_pm$tau2),
  I2 = c(fit_dl$I2, fit_reml$I2, fit_pm$I2),
  H2 = c(fit_dl$H2, fit_reml$H2, fit_pm$H2),
  QE = c(fit_dl$QE, fit_reml$QE, fit_pm$QE),
  QE_p = c(fit_dl$QEp, fit_reml$QEp, fit_pm$QEp)
)
print(heterogeneity_summary, digits=4)

packageVersion("metafor")
sessionInfo()
