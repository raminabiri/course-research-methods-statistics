# Module 09.10 — synthetic grouped data only
# Rank convention: 0 = most deprived; 1 = least deprived.

dat <- data.frame(
  group = c("Most deprived", "Q2", "Q3", "Q4", "Least deprived"),
  population = c(200000, 250000, 220000, 180000, 150000),
  deaths = c(240, 225, 154, 90, 45)
)

required <- c("population", "deaths")
if (!all(required %in% names(dat))) stop("Missing required columns.")
if (any(!is.finite(as.matrix(dat[required])))) stop("Inputs must be finite.")
if (any(dat$population <= 0) || any(dat$deaths < 0)) {
  stop("Population must be positive and deaths non-negative.")
}

dat$rate <- dat$deaths / dat$population * 1e5
dat$p <- dat$population / sum(dat$population)
dat$rank <- c(0, head(cumsum(dat$p), -1)) + dat$p / 2

# Weighted linear regression for the absolute gradient.
fit <- lm(rate ~ rank, data = dat, weights = population)
yp <- as.numeric(predict(fit, newdata = data.frame(rank = c(0, 1))))
SII <- yp[2] - yp[1]
if (any(!is.finite(yp)) || any(yp <= 0)) stop("RII is not interpretable: endpoint predictions must be finite and positive.")
RII <- yp[2] / yp[1]

# Grouped concentration index for rates, population-weighted.
mu <- weighted.mean(dat$rate, dat$population)
if (mu <= 0) stop("CI undefined when mean outcome is zero.")
CI <- 2 * sum(dat$p * (dat$rate - mu) * (dat$rank - 0.5)) / mu

cat("SII (rank 1 minus rank 0):", SII, "\n")
cat("RII (rank 1 divided by rank 0):", RII, "\n")
cat("CI (rank 0 deprived to rank 1 advantaged):", CI, "\n")
print(dat[, c("group", "rate", "p", "rank")])

# Concentration curve: cumulative population vs cumulative deaths.
# The curve has n + 1 boundary points, unlike the n-row grouped data.
curve_data <- data.frame(
  cum_pop = c(0, cumsum(dat$p)),
  cum_deaths = c(0, cumsum(dat$deaths / sum(dat$deaths)))
)
stopifnot(nrow(curve_data) == nrow(dat) + 1L)
plot(curve_data$cum_pop, curve_data$cum_deaths, type = "b",
     xlim = c(0, 1), ylim = c(0, 1),
     xlab = "Cumulative population (deprived to advantaged)",
     ylab = "Cumulative deaths", main = "Synthetic concentration curve")
abline(0, 1, lty = 2)

# Point estimates only. For GBD uncertainty, calculate the complete statistic
# separately for each available Draw; do not treat UI limits as ordinary SEs.
