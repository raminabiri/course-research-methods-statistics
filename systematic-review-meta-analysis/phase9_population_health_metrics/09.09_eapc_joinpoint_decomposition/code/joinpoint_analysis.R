# Module 09.09 — Joinpoint analysis using the independent CRAN package
# All observations below are SYNTHETIC teaching data.
# This is NOT the official NCI Joinpoint Regression Program.

if (!requireNamespace("joinpoint", quietly = TRUE)) {
  stop("Package 'joinpoint' is required. Install it with install.packages('joinpoint').")
}
if (utils::packageVersion("joinpoint") < "0.1.0") {
  stop("This teaching script expects joinpoint >= 0.1.0; check the current API.")
}

set.seed(90909)
year <- 1990:2023
# Synthetic rate with two broad slope regimes plus random variation.
rate <- ifelse(
  year <= 2005,
  120 * exp(0.018 * (year - 1990)),
  120 * exp(0.018 * (2005 - 1990)) * exp(-0.012 * (year - 2005))
)
rate <- rate * exp(rnorm(length(year), 0, 0.025))
dat <- data.frame(year = year, rate = rate)

# One row per time point; year values are actual calendar years.
stopifnot(!anyDuplicated(dat$year), all(is.finite(dat$rate)), all(dat$rate > 0))

fit <- joinpoint::joinpoint(
  dat, year, rate,
  kmax = 2,
  method = "permutation",
  ci_method = "parametric"
)

out_dir <- "output_joinpoint"
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)
saveRDS(fit, file.path(out_dir, "joinpoint_fit.rds"))

selection <- joinpoint::model_selection(fit)
utils::write.csv(selection$selected,
                 file.path(out_dir, "selected_model.csv"),
                 row.names = FALSE)

# Export all fitted-model result tables when supported by the installed version.
joinpoint::jp_export(fit, dir = out_dir, prefix = "joinpoint", model = "all")

png(file.path(out_dir, "model_selection.png"), width = 1400, height = 900, res = 140)
print(joinpoint::plot_selection(fit))
dev.off()

png(file.path(out_dir, "residuals_time.png"), width = 1400, height = 900, res = 140)
print(joinpoint::plot_residuals(fit, type = "time"))
dev.off()

png(file.path(out_dir, "residuals_acf.png"), width = 1400, height = 900, res = 140)
print(joinpoint::plot_residuals(fit, type = "acf"))
dev.off()

cat("Synthetic Joinpoint analysis completed.\n")
cat("Package version:", as.character(utils::packageVersion("joinpoint")), "\n")
cat("Output directory:", normalizePath(out_dir), "\n")
cat("Selected model:\n")
print(selection$selected)

# Interpret selected joinpoints cautiously:
# - the package is an independent R implementation, not NCI software;
# - the data are synthetic;
# - permutation p-values have Monte Carlo variability;
# - model selection and segment slopes are not causal evidence;
# - for GBD analyses, point-estimate regression does not automatically
#   propagate the full draw-level uncertainty.
