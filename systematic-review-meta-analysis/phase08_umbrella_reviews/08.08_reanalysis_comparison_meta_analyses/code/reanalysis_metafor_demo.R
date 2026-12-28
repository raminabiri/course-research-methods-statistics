# 08.08 — Reanalysis of one outcome using study-level log risk ratios
# All data are synthetic. This script is an educational example, not a universal model.

required_package <- "metafor"
if (!requireNamespace(required_package, quietly = TRUE)) {
  stop("Package 'metafor' is required. Install it with install.packages('metafor').")
}

args <- commandArgs(trailingOnly = TRUE)
input_file <- if (length(args) >= 1) args[[1]] else
  file.path("data", "reanalysis_demo_data.csv")

dat <- read.csv(input_file, stringsAsFactors = FALSE, check.names = FALSE)

required_columns <- c(
  "Study_ID", "Outcome_ID", "Comparison_ID", "Timepoint",
  "Effect_measure", "Effect_direction", "yi", "sei"
)
missing_columns <- setdiff(required_columns, names(dat))
if (length(missing_columns) > 0) {
  stop("Missing required columns: ", paste(missing_columns, collapse = ", "))
}

if (nrow(dat) < 2) stop("At least two study rows are required for this demonstration. Statistical independence must be assessed from study provenance and design.")
for (field in c("Study_ID", "Outcome_ID", "Comparison_ID", "Timepoint", "Effect_measure", "Effect_direction")) {
  if (anyNA(dat[[field]]) || any(trimws(as.character(dat[[field]])) == "")) stop("Missing or blank value in ", field)
}
if (anyDuplicated(dat$Study_ID)) {
  stop("Duplicate Study_ID detected. Resolve multiple reports/effects before analysis.")
}
if (length(unique(dat$Outcome_ID)) != 1 ||
    length(unique(dat$Comparison_ID)) != 1 ||
    length(unique(dat$Timepoint)) != 1) {
  stop("This script accepts one Outcome_ID, Comparison_ID and Timepoint per run.")
}
if (!all(dat$Effect_direction == "Benefit_if_below_1")) stop("This demonstration requires harmonized effect direction: benefit if RR < 1.")
if (!all(dat$Effect_measure == "logRR")) {
  stop("This demonstration accepts logRR only. Do not mix effect measures.")
}
if (!is.numeric(dat$yi) || !is.numeric(dat$sei) ||
    any(!is.finite(dat$yi)) || any(!is.finite(dat$sei)) ||
    any(dat$sei <= 0)) {
  stop("yi and sei must be finite numeric values; sei must be greater than zero.")
}

cat("R version:", R.version.string, "\n")
cat("metafor version:", as.character(utils::packageVersion("metafor")), "\n")
cat("Studies:", nrow(dat), "\n")
cat("Outcome:", unique(dat$Outcome_ID), "\n")
cat("Comparison:", unique(dat$Comparison_ID), "\n")
cat("Timepoint:", unique(dat$Timepoint), "\n")
cat("Effect measure: logRR\n\n")

# Primary teaching model: random effects with REML.
# This is a demonstration choice, not a universal recommendation.
fit_re <- metafor::rma.uni(
  yi = yi,
  sei = sei,
  data = dat,
  method = "REML",
  test = "knha"
)

cat("Random-effects model (REML; Knapp-Hartung test):\n")
print(summary(fit_re))

pred <- predict(fit_re)
cat("\nPrediction interval on log scale:\n")
print(pred)
if (!is.null(pred$pi.lb) && !is.null(pred$pi.ub)) {
  cat("Prediction interval on RR scale:", exp(pred$pi.lb), "to", exp(pred$pi.ub), "\n")
}

# Fixed-effect result is shown only as a model-sensitivity comparison.
fit_fe <- metafor::rma.uni(
  yi = yi,
  sei = sei,
  data = dat,
  method = "FE"
)

cat("\nFixed-effect comparison (sensitivity only):\n")
print(summary(fit_fe))

# Forest plot labels are exponentiated to show the RR scale.
grDevices::pdf("reanalysis_forest_plot.pdf", width = 8, height = 6)
metafor::forest(
  fit_re,
  slab = dat$Study_ID,
  atransf = exp,
  refline = 0,
  xlab = "Risk ratio (axis labels exponentiated)"
)
grDevices::dev.off()

capture.output(
  list(random_effects = summary(fit_re), prediction_interval = pred,
       fixed_effect_sensitivity = summary(fit_fe)),
  file = "reanalysis_model_output.txt"
)

cat("\nSaved reanalysis_forest_plot.pdf and reanalysis_model_output.txt\n")
cat("Reminder: inspect clinical/methodological diversity, risk of bias,",
    "and the independence of all effects before interpreting results.\n")
