# P6-M27: Secondary analyses of GBD estimates
# Educational example only. All data generated below are synthetic.
# The script has not been executed in a live R environment for this repository commit.

# 1) Direct age standardization
calculate_asr <- function(data, rate_col = "rate",
                           weight_col = "standard_weight",
                           scale_weights = TRUE) {
  stopifnot(all(c(rate_col, weight_col) %in% names(data)))
  d <- data[complete.cases(data[, c(rate_col, weight_col)]), ]
  if (nrow(d) == 0) stop("No complete age-specific rates and weights.")
  if (any(d[[weight_col]] < 0)) stop("Standard weights must be non-negative.")
  if (sum(d[[weight_col]]) <= 0) stop("Sum of standard weights must be positive.")
  w <- d[[weight_col]]
  if (scale_weights) w <- w / sum(w)
  sum(d[[rate_col]] * w)
}

# 2) EAPC from log-linear regression
calculate_eapc <- function(data, year_col = "year", rate_col = "ASR",
                           conf_level = 0.95) {
  stopifnot(all(c(year_col, rate_col) %in% names(data)))
  d <- data[complete.cases(data[, c(year_col, rate_col)]), ]
  if (nrow(d) < 3) stop("At least three time points are required for this example.")
  if (any(d[[rate_col]] <= 0)) stop("Log-linear EAPC requires positive rates.")
  fit <- lm(log(d[[rate_col]]) ~ d[[year_col]])
  beta <- unname(coef(fit)[2])
  se <- sqrt(vcov(fit)[2, 2])
  alpha <- 1 - conf_level
  crit <- qt(1 - alpha / 2, df = df.residual(fit))
  beta_ci <- beta + c(-1, 1) * crit * se
  eapc <- 100 * (exp(beta) - 1)
  eapc_ci <- 100 * (exp(beta_ci) - 1)
  list(
    model = fit,
    beta = beta,
    EAPC = eapc,
    lower = eapc_ci[1],
    upper = eapc_ci[2],
    note = paste(
      "Regression CI for the secondary log-linear model;",
      "does not automatically propagate GBD draw-level uncertainty."
    )
  )
}

# 3) Three-factor Shapley decomposition of absolute event counts
# D = population_size * sum(age_share_i * age_specific_rate_i)
# Rates must be expressed as events per person, not per 100,000.
decompose_three_factor <- function(pop0, share0, rate0,
                                   pop1, share1, rate1) {
  stopifnot(length(share0) == length(rate0),
            length(share1) == length(rate1),
            length(share0) == length(share1))
  if (any(share0 < 0) || any(share1 < 0) ||
      abs(sum(share0) - 1) > 1e-8 ||
      abs(sum(share1) - 1) > 1e-8) {
    stop("Age shares must be non-negative and sum to one in each period.")
  }
  if (any(rate0 < 0) || any(rate1 < 0) || pop0 < 0 || pop1 < 0) {
    stop("Population and rates must be non-negative.")
  }

  factors0 <- list(pop = pop0, age = share0, rate = rate0)
  factors1 <- list(pop = pop1, age = share1, rate = rate1)

  value <- function(f) {
    f$pop * sum(f$age * f$rate)
  }

  permutations <- list(
    c("pop", "age", "rate"),
    c("pop", "rate", "age"),
    c("age", "pop", "rate"),
    c("age", "rate", "pop"),
    c("rate", "pop", "age"),
    c("rate", "age", "pop")
  )

  effects <- c(pop = 0, age = 0, rate = 0)
  for (perm in permutations) {
    current <- factors0
    for (factor_name in perm) {
      before <- value(current)
      current[[factor_name]] <- factors1[[factor_name]]
      after <- value(current)
      effects[factor_name] <- effects[factor_name] + (after - before) / length(permutations)
    }
  }

  total0 <- value(factors0)
  total1 <- value(factors1)
  list(
    baseline = total0,
    final = total1,
    change = total1 - total0,
    components = effects,
    check_sum = sum(effects),
    identity_check = isTRUE(all.equal(sum(effects), total1 - total0))
  )
}

# 4) Synthetic example for standardization and EAPC
synthetic_asr <- data.frame(
  year = 2015:2023,
  ASR = c(145, 142, 140, 137, 135, 132, 130, 127, 124)
)

synthetic_age_rates <- data.frame(
  age_group = c("0-14", "15-64", "65+"),
  rate = c(12, 95, 510),
  standard_weight = c(0.25, 0.60, 0.15)
)

cat("Synthetic ASR:", calculate_asr(synthetic_age_rates), "\n")
print(calculate_eapc(synthetic_asr))

# 5) Synthetic decomposition example
# Age-specific rates are per person, not per 100,000.
decomp <- decompose_three_factor(
  pop0 = 1.0e6,
  share0 = c(0.25, 0.60, 0.15),
  rate0 = c(0.00012, 0.00095, 0.00510),
  pop1 = 1.2e6,
  share1 = c(0.20, 0.58, 0.22),
  rate1 = c(0.00010, 0.00080, 0.00470)
)
print(decomp)

# 6) Joinpoint
# Use the official NCI Joinpoint Regression Program for formal analysis.
# This script intentionally does not approximate the NCI permutation-test
# model-selection procedure. Record software version, joinpoint limits,
# error/variance assumptions, weighting, transformation, APC and AAPC.
