# P2-M14 — Meta-regression with metafor
# Synthetic data only. Each row represents one independent study effect.

if (!requireNamespace("metafor", quietly = TRUE)) install.packages("metafor")
library(metafor)
set.seed(14014)

k <- 30
dat <- data.frame(
  study = paste0("Study_", 1:k),
  mean_age = runif(k, 38, 76),
  icu = factor(sample(c("General", "ICU"), k, replace = TRUE,
                      prob = c(0.60, 0.40)),
               levels = c("General", "ICU")),
  followup = runif(k, 1, 18)
)
dat$vi <- runif(k, 0.012, 0.055)
dat$sei <- sqrt(dat$vi)
dat$yi <- -0.42 +
  0.010 * (dat$mean_age - mean(dat$mean_age)) +
  0.16 * (dat$icu == "ICU") +
  0.012 * (dat$followup - mean(dat$followup)) +
  rnorm(k, 0, 0.18) + rnorm(k, 0, dat$sei)

dat$mean_age_c <- dat$mean_age - mean(dat$mean_age)
dat$followup_c <- dat$followup - mean(dat$followup)

summary(dat)
table(dat$icu)
cor(dat[c("mean_age_c", "followup_c")])

fit_null <- rma(yi, vi, data = dat, method = "REML", test = "knha")
fit_age <- rma(yi, vi, mods = ~ mean_age_c, data = dat,
               method = "REML", test = "knha")
fit_icu <- rma(yi, vi, mods = ~ icu, data = dat,
               method = "REML", test = "knha")
fit_multi <- rma(yi, vi,
                 mods = ~ mean_age_c + icu + followup_c,
                 data = dat, method = "REML", test = "knha")
summary(fit_null)
summary(fit_age)
summary(fit_icu)
summary(fit_multi)

# Omnibus test of moderator coefficients, excluding intercept.
anova(fit_multi, btt = 2:4)

# Interaction: does follow-up slope differ by setting?
fit_interaction <- rma(yi, vi, mods = ~ followup_c * icu,
                       data = dat, method = "REML", test = "knha")
summary(fit_interaction)

# Meta-regression plot: study-level association only.
plot(dat$mean_age, dat$yi, pch = 19,
     xlab = "Study mean age (years)", ylab = "Log risk ratio")
abline(fit_age, lwd = 2)
abline(h = 0, lty = 2)

# Permutation test; does not address confounding or ecological bias.
set.seed(14015)
permutest(fit_multi, iter = 9999)

c(tau2_null = fit_null$tau2,
  tau2_age = fit_age$tau2,
  tau2_multi = fit_multi$tau2)

# Example template for dependent effects from the same study.
# Provide a justified sampling variance-covariance matrix V.
# fit_mv <- rma.mv(yi, V = V, mods = ~ moderator,
#                  random = ~ 1 | study_id/effect_id,
#                  data = dependent_dat, method = "REML")
# summary(fit_mv)
# Optional cluster-robust inference when independent study clusters
# are sufficiently numerous:
# clubSandwich::coef_test(fit_mv, vcov = "CR2")

sessionInfo()
