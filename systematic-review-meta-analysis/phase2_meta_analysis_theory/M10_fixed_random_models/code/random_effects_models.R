# P2-M10: Common-effect and random-effects meta-analysis
# Synthetic teaching data only.

if (!requireNamespace("metafor", quietly = TRUE)) {
  install.packages("metafor")
}
library(metafor)

dat <- data.frame(
  study = c("A", "B", "C", "D", "E"),
  yi    = c(0.20, 0.35, 0.10, 0.55, 0.30),
  sei   = c(0.10, 0.15, 0.12, 0.20, 0.14)
)

# vi is sampling variance, not standard error.
dat$vi <- dat$sei^2

# Common/equal-effects model.
fit_ce <- rma(yi, vi, data=dat, method="EE")

# Random-effects models with different tau-squared estimators.
fit_dl <- rma(yi, vi, data=dat, method="DL", test="z")
fit_reml_wald <- rma(yi, vi, data=dat, method="REML", test="z")
fit_reml_hk <- rma(yi, vi, data=dat, method="REML", test="knha")
fit_pm_hk <- rma(yi, vi, data=dat, method="PM", test="knha")

summary(fit_ce)
summary(fit_dl)
summary(fit_reml_wald)
summary(fit_reml_hk)
summary(fit_pm_hk)

comparison <- data.frame(
  model=c("Common", "DL-Wald", "REML-Wald", "REML-HK", "PM-HK"),
  estimate=c(
    as.numeric(coef(fit_ce)),
    as.numeric(coef(fit_dl)),
    as.numeric(coef(fit_reml_wald)),
    as.numeric(coef(fit_reml_hk)),
    as.numeric(coef(fit_pm_hk))
  ),
  tau2=c(
    NA_real_, fit_dl$tau2, fit_reml_wald$tau2,
    fit_reml_hk$tau2, fit_pm_hk$tau2
  ),
  ci_lb=c(
    fit_ce$ci.lb, fit_dl$ci.lb, fit_reml_wald$ci.lb,
    fit_reml_hk$ci.lb, fit_pm_hk$ci.lb
  ),
  ci_ub=c(
    fit_ce$ci.ub, fit_dl$ci.ub, fit_reml_wald$ci.ub,
    fit_reml_hk$ci.ub, fit_pm_hk$ci.ub
  )
)

print(comparison, digits=4)
weights(fit_ce)
weights(fit_dl)

packageVersion("metafor")
sessionInfo()
