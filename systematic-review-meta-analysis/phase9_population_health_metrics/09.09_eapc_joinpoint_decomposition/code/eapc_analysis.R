# Module 09.09: EAPC analysis
# All fallback observations generated below are SYNTHETIC teaching data.

options(stringsAsFactors = FALSE)

input_file <- "eapc_input.csv"
output_dir <- "output_eapc"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

if (file.exists(input_file)) {
  dat <- read.csv(input_file)
  required <- c("year", "rate")
  if (!all(required %in% names(dat))) {
    stop("Input CSV must contain columns named 'year' and 'rate'.")
  }
  dat <- dat[, required]
  message("Using user-supplied input: ", input_file)
} else {
  # Synthetic annual rates: declining long-term pattern with small variation.
  set.seed(909)
  year <- 1990:2023
  rate <- 150 * exp(-0.018 * (year - 1990)) *
    exp(0.035 * sin((year - 1990) / 3)) *
    exp(rnorm(length(year), mean = 0, sd = 0.018))
  dat <- data.frame(year = year, rate = rate)
  message("No input CSV found. Using SYNTHETIC teaching data.")
}

if (!is.numeric(dat$year) || !is.numeric(dat$rate)) {
  stop("Both 'year' and 'rate' must be numeric.")
}
if (anyNA(dat$year) || anyNA(dat$rate)) {
  stop("Year and rate must not contain missing values.")
}
dat <- dat[order(dat$year), ]
if (anyDuplicated(dat$year)) stop("Each year must appear only once.")
if (any(!is.finite(dat$year)) || any(!is.finite(dat$rate))) {
  stop("Year and rate must be finite numeric values.")
}
if (any(dat$rate <= 0)) {
  stop("EAPC log-linear model requires strictly positive rates.")
}
if (nrow(dat) < 3) stop("At least three observations are required.")
if (any(diff(dat$year) <= 0)) stop("Years must be strictly increasing.")
if (any(diff(dat$year) > 1)) {
  warning("The series has missing calendar years; the model uses actual year values.")
}

# Use actual calendar years, not row numbers.
fit <- lm(log(rate) ~ year, data = dat)
beta <- unname(coef(fit)[["year"]])
se_beta <- unname(summary(fit)$coefficients["year", "Std. Error"])
df <- df.residual(fit)
critical_t <- qt(0.975, df = df)

beta_ci <- beta + c(-1, 1) * critical_t * se_beta
eapc <- 100 * (exp(beta) - 1)
eapc_ci <- 100 * (exp(beta_ci) - 1)

summary_out <- data.frame(
  n_years = nrow(dat),
  first_year = min(dat$year),
  last_year = max(dat$year),
  intercept = unname(coef(fit)[["(Intercept)"]]),
  beta = beta,
  standard_error_beta = se_beta,
  EAPC_percent = eapc,
  CI95_lower_percent = eapc_ci[1],
  CI95_upper_percent = eapc_ci[2],
  r_squared = summary(fit)$r.squared,
  residual_df = df
)

write.csv(summary_out, file.path(output_dir, "eapc_summary.csv"),
          row.names = FALSE)
write.csv(dat, file.path(output_dir, "eapc_data_used.csv"),
          row.names = FALSE)

png(file.path(output_dir, "eapc_plot.png"),
    width = 1200, height = 800, res = 140)
plot(dat$year, dat$rate, pch = 19,
     xlab = "Calendar year", ylab = "Rate",
     main = sprintf("EAPC = %.2f%% (95%% CI %.2f to %.2f)",
                    eapc, eapc_ci[1], eapc_ci[2]))
pred <- exp(predict(fit, newdata = data.frame(year = dat$year)))
lines(dat$year, pred, lwd = 2)
dev.off()

cat("\nEAPC analysis completed.\n")
print(summary_out)
cat("\nOutputs saved in: ", normalizePath(output_dir), "\n")

# Interpretation reminder:
# This OLS confidence interval describes uncertainty in the fitted
# log-linear slope under the model assumptions. It is not the full
# uncertainty interval of GBD estimates or their posterior draws.
