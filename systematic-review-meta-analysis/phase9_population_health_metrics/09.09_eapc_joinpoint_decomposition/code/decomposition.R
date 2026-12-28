# Module 09.09: Das Gupta decomposition
# All values in this script are SYNTHETIC teaching data.

options(stringsAsFactors = FALSE)

output_dir <- "output_decomposition"
dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

# Synthetic example: three age groups, two time points.
dat <- data.frame(
  year = rep(c(1990, 2023), each = 3),
  age_group = rep(c("0-14", "15-64", "65+"), times = 2),
  population = c(250000, 650000, 100000,
                220000, 680000, 180000),
  rate_per_100000 = c(12, 35, 90,
                      8, 28, 75)
)

years <- sort(unique(dat$year))
if (length(years) != 2) stop("Exactly two years are required.")
age_groups <- unique(dat$age_group)

prepare_year <- function(y) {
  d <- dat[dat$year == y, ]
  d <- d[match(age_groups, d$age_group), ]
  if (anyNA(d$population) || anyNA(d$rate_per_100000)) {
    stop("Every age group must have population and rate in both years.")
  }
  if (any(d$population < 0) || any(d$rate_per_100000 < 0)) {
    stop("Population and rates must be non-negative.")
  }
  P <- sum(d$population)
  A <- d$population / P
  R <- d$rate_per_100000 / 100000
  list(P = P, A = A, R = R)
}

x0 <- prepare_year(years[1])
x1 <- prepare_year(years[2])

burden <- function(P, A, R) {
  P * sum(A * R)
}

N0 <- burden(x0$P, x0$A, x0$R)
N1 <- burden(x1$P, x1$A, x1$R)
observed_change <- N1 - N0

# Six possible orders for replacing P, A and R.
orders <- list(
  c("P", "A", "R"),
  c("P", "R", "A"),
  c("A", "P", "R"),
  c("A", "R", "P"),
  c("R", "P", "A"),
  c("R", "A", "P")
)

contribution_by_order <- matrix(
  0, nrow = length(orders), ncol = 3,
  dimnames = list(NULL, c("population_growth",
                          "age_structure_change",
                          "age_specific_rate_change"))
)

for (i in seq_along(orders)) {
  current <- x0
  previous_value <- burden(current$P, current$A, current$R)

  for (factor_name in orders[[i]]) {
    current[[factor_name]] <- x1[[factor_name]]
    new_value <- burden(current$P, current$A, current$R)
    column_name <- switch(
      factor_name,
      P = "population_growth",
      A = "age_structure_change",
      R = "age_specific_rate_change"
    )
    contribution_by_order[i, column_name] <-
      new_value - previous_value
    previous_value <- new_value
  }
}

# Das Gupta/Shapley-style symmetric average across all permutations.
components <- colMeans(contribution_by_order)
decomposed_change <- sum(components)
tolerance <- 1e-8 * max(1, abs(observed_change))

if (abs(decomposed_change - observed_change) > tolerance) {
  stop("Additivity check failed: components do not sum to total change.")
}

result <- data.frame(
  component = names(components),
  contribution_cases = as.numeric(components)
)
result <- rbind(
  result,
  data.frame(component = "total_observed_change",
             contribution_cases = observed_change)
)

write.csv(result,
          file.path(output_dir, "decomposition_components.csv"),
          row.names = FALSE)
write.csv(dat,
          file.path(output_dir, "decomposition_input.csv"),
          row.names = FALSE)

cat("\nDas Gupta decomposition completed.\n")
cat("Baseline count: ", round(N0, 3), "\n")
cat("Final count: ", round(N1, 3), "\n")
cat("Observed change: ", round(observed_change, 3), "\n\n")
print(result)
cat("\nAdditivity check passed.\n")
cat("Outputs saved in: ", normalizePath(output_dir), "\n")

# Interpretation reminder:
# The epidemiological component is the contribution of changes in
# age-specific rates under this accounting decomposition. It is not
# an identified causal effect of a prevention or treatment programme.
