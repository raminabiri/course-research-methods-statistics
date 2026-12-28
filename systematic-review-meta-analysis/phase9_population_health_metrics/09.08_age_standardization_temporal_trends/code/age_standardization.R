# Module 09.08 — Age standardization
# Educational example only. All data below are synthetic.
# This script is not an implementation of IHME's internal GBD pipeline.

calculate_asr <- function(data,
                          age_col = "age_group",
                          rate_col = "rate",
                          weight_col = "standard_weight") {
  required <- c(age_col, rate_col, weight_col)
  missing_cols <- setdiff(required, names(data))
  if (length(missing_cols)) {
    stop("Missing required column(s): ", paste(missing_cols, collapse = ", "))
  }
  d <- data[, required, drop = FALSE]
  names(d) <- c("age_group", "rate", "weight")

  if (anyNA(d)) stop("Age groups, rates, and weights must not contain missing values.")
  if (anyDuplicated(d$age_group)) stop("Each age group must occur exactly once.")
  if (!is.numeric(d$rate) || !is.numeric(d$weight)) {
    stop("Rate and standard_weight must be numeric.")
  }
  if (any(!is.finite(d$rate)) || any(!is.finite(d$weight))) {
    stop("Rates and weights must be finite.")
  }
  if (any(d$rate < 0)) stop("Rates must be non-negative.")
  if (any(d$weight < 0) || sum(d$weight) <= 0) {
    stop("Weights must be non-negative and have a positive sum.")
  }

  d$normalized_weight <- d$weight / sum(d$weight)
  d$weighted_rate <- d$rate * d$normalized_weight

  list(
    asr = sum(d$weighted_rate),
    details = d,
    weight_sum = sum(d$normalized_weight),
    unit = "Same unit as the age-specific input rates"
  )
}

calculate_smr <- function(observed, expected) {
  if (length(observed) != 1L || length(expected) != 1L ||
      !is.finite(observed) || !is.finite(expected) ||
      observed < 0 || expected <= 0) {
    stop("Observed must be >= 0 and expected must be > 0.")
  }
  observed / expected
}

# Synthetic example: rates per 100,000 person-years.
synthetic_rates <- data.frame(
  age_group = c("0-14", "15-64", "65+"),
  rate = c(2, 20, 100),
  standard_weight = c(0.50, 0.30, 0.20)
)

result <- calculate_asr(synthetic_rates)
print(result$details)
cat("Synthetic ASR:", result$asr, "per 100,000 person-years\n")
stopifnot(abs(result$weight_sum - 1) < 1e-10)
stopifnot(abs(result$asr - 27) < 1e-10)

# Synthetic indirect-standardization example.
# Reference rates per 100,000; study population by age.
study_population <- c(50000, 30000, 20000)
reference_rates <- c(2, 20, 100)
expected_events <- sum(study_population * reference_rates / 100000)
observed_events <- 35
smr <- calculate_smr(observed_events, expected_events)

cat("Expected events:", expected_events, "\n")
cat("Synthetic SMR:", smr, "\n")

# Important:
# - Match age bands exactly before calculating an ASR.
# - Do not mix crude rates, age-specific rates, and age-standardized rates.
# - For GBD draw-level uncertainty, calculate the ASR separately for each draw.
# - This code does not reproduce CODEm, DisMod-MR, or IHME's GBD estimation system.
