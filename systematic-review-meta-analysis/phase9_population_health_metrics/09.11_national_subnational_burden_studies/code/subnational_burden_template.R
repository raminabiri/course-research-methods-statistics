# Module 09.11 — synthetic teaching data only.
# No real province or disease estimates are represented.

regions <- c("Province_A", "Province_B", "Province_C")
ages <- c("0-14", "15-64", "65+")
standard_pop <- data.frame(
  age = factor(ages, levels = ages),
  standard_weight = c(20000, 60000, 20000)
)

# expand.grid: age varies fastest; values below follow region-major order.
dat <- expand.grid(
  age = ages,
  region = regions,
  KEEP.OUT.ATTRS = FALSE,
  stringsAsFactors = FALSE
)
dat$age <- factor(dat$age, levels = ages)
dat$population <- c(30000, 65000, 5000,
                    25000, 68000, 7000,
                    22000, 62000, 8000)
dat$cases <- c(30, 130, 45, 20, 110, 50, 25, 125, 64)

if (anyDuplicated(dat[c("region", "age")])) stop("Duplicate region-age rows.")
if (any(!is.finite(dat$population)) || any(dat$population <= 0)) {
  stop("Population denominators must be finite and positive.")
}
if (any(!is.finite(dat$cases)) || any(dat$cases < 0)) {
  stop("Case counts must be finite and non-negative.")
}
if (nrow(dat) != length(regions) * length(ages)) {
  stop("Incomplete region-age grid.")
}

dat$rate_per_100k <- dat$cases / dat$population * 1e5
dat <- merge(dat, standard_pop, by = "age", all.x = TRUE, sort = FALSE)
if (anyNA(dat$standard_weight)) stop("Missing standard-population weights.")
if (abs(sum(unique(dat[c("age", "standard_weight")])$standard_weight) - 1e5) > 1e-6) {
  stop("Standard population weights must sum to 100,000.")
}
dat$weighted_rate <- dat$rate_per_100k *
  dat$standard_weight / sum(standard_pop$standard_weight)

asr <- aggregate(weighted_rate ~ region, data = dat, FUN = sum)
names(asr)[2] <- "age_standardized_rate_per_100k"
totals <- aggregate(cbind(cases, population) ~ region, data = dat, FUN = sum)
totals$crude_rate_per_100k <- totals$cases / totals$population * 1e5
results <- merge(totals, asr, by = "region", sort = TRUE)
# Regression checks for the synthetic teaching fixture (not real data).
expected_asr <- c(320, 0.2*80 + 0.6*(110/68000*1e5) + 0.2*(50/7000*1e5),
                  0.2*(25/22000*1e5) + 0.6*(125/62000*1e5) + 0.2*800)
stopifnot(identical(as.character(results$region), regions),
          all(results$cases == c(205, 180, 214)),
          all(results$population == c(100000, 100000, 92000)),
          max(abs(results$age_standardized_rate_per_100k - expected_asr)) < 1e-8)

cat("Crude and directly age-standardized rates (synthetic):\n")
print(results)

# Two source extracts with non-equivalent case definitions.
source_a <- data.frame(region = regions, year = 2024,
                       definition = "lab-confirmed",
                       measure = "reported_cases",
                       value = c(205, 180, 214))
stopifnot(all(source_a$value[match(results$region, source_a$region)] == results$cases))
source_b <- data.frame(region = regions, year = 2024,
                       definition = "clinical-suspected",
                       measure = "reported_cases",
                       value = c(290, 250, 305))
comparison <- merge(source_a, source_b, by = c("region", "year"),
                    suffixes = c("_sourceA", "_sourceB"))
comparison$definitions_match <- comparison$definition_sourceA ==
  comparison$definition_sourceB
cat("\nSource comparison — do not pool unlike definitions without a rule:\n")
print(comparison)

# Synthetic example of incomplete registration correction.
# This is a scenario calculation, not a recommended universal correction.
observed <- 800
capture_probability <- 0.80
corrected_scenario <- observed / capture_probability
cat("\nIllustrative corrected count under p=0.80:", corrected_scenario, "\n")

# Real analyses need uncertainty for the capture probability, age-specific
# registration completeness, stable geographic boundaries, case mapping,
# and validation appropriate to the temporal/spatial prediction task.
