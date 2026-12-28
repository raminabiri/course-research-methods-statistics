# Phase 9.10 — synthetic teaching data only
dat <- data.frame(
  group = c("Most deprived", "Q2", "Q3", "Q4", "Least deprived"),
  population = c(200000, 250000, 220000, 180000, 150000),
  deaths = c(240, 225, 154, 90, 45)
)
dat$rate <- dat$deaths / dat$population * 1e5
dat$p <- dat$population / sum(dat$population)
dat$rank <- c(0, head(cumsum(dat$p), -1)) + dat$p / 2

# Weighted linear regression: SII is predicted value at rank 1 minus rank 0
fit <- lm(rate ~ rank, data = dat, weights = population)
yp <- predict(fit, newdata = data.frame(rank = c(0, 1)))
SII <- unname(yp[2] - yp[1])
RII <- unname(yp[2] / yp[1])

# Grouped-data concentration index; rank runs from deprived to advantaged
mu <- weighted.mean(dat$rate, dat$population)
CI <- 2 * sum(dat$p * (dat$rate - mu) * (dat$rank - 0.5)) / mu
cat("SII:", SII, "\nRII:", RII, "\nCI:", CI, "\n")
print(dat[, c("group", "rate", "p", "rank")])

# Concentration curve: cumulative population vs cumulative outcome
dat$cum_pop <- c(0, cumsum(dat$p))
dat$cum_outcome <- c(0, cumsum(dat$deaths / sum(dat$deaths)))
plot(dat$cum_pop, dat$cum_outcome, type = "b", xlim = c(0,1), ylim = c(0,1),
     xlab = "Cumulative population (deprived to advantaged)",
     ylab = "Cumulative deaths", main = "Synthetic concentration curve")
abline(0, 1, lty = 2)
# Educational approximation only; real analyses need uncertainty,
# model diagnostics, and possibly a bounded-outcome corrected CI.