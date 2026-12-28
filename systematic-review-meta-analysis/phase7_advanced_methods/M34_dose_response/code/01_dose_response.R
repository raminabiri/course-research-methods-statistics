# P7-M34: Dose-response meta-analysis
# EDUCATIONAL ONLY: all records in the CSV are synthetic.
# This script has not been executed in the authoring environment.

required <- c("dosresmeta", "rms", "mixmeta")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  stop("Install required package(s): ", paste(missing, collapse = ", "))
}

library(dosresmeta)
library(rms)
library(mixmeta)

cat("R version:", R.version.string, "\n")
for (pkg in required) {
  cat(pkg, "version:", as.character(packageVersion(pkg)), "\n")
}

candidate_paths <- c(
  "code/data/dose_response_synthetic.csv",
  "systematic-review-meta-analysis/phase7_advanced_methods/M34_dose_response/code/data/dose_response_synthetic.csv",
  "data/dose_response_synthetic.csv"
)
available_paths <- candidate_paths[file.exists(candidate_paths)]
if (length(available_paths) == 0) {
  stop("Could not locate dose_response_synthetic.csv; set the working directory.")
}
dat <- read.csv(available_paths[1], na.strings = c("", "NA"))

required_columns <- c("study", "type", "dose", "cases", "n", "logrr", "se")
if (!all(required_columns %in% names(dat))) {
  stop("Required columns are missing.")
}
if (any(dat$dose < 0, na.rm = TRUE) || any(dat$cases < 0, na.rm = TRUE) ||
    any(dat$n <= 0, na.rm = TRUE) || any(dat$cases > dat$n, na.rm = TRUE)) {
  stop("Dose, case count, or person-time values are invalid.")
}
if (anyDuplicated(dat[c("study", "dose")])) {
  stop("Duplicate study-dose rows detected.")
}
if (any(!is.finite(dat$logrr[!is.na(dat$logrr)]))) {
  stop("Non-finite log relative rate values detected.")
}
if (any(dat$type != "ir")) {
  stop("This synthetic example is designed for incidence-rate data (type='ir').")
}

cat("Number of studies:", length(unique(dat$study)), "\n")
print(table(dat$study))
print(range(dat$dose, na.rm = TRUE))

linear_2stage <- dosresmeta(
  formula = logrr ~ dose,
  id = study,
  type = type,
  se = se,
  covariance = "gl",
  cases = cases,
  n = n,
  data = dat,
  method = "reml",
  proc = "2stage"
)
cat("\nLinear two-stage model\n")
print(summary(linear_2stage))
print(predict(linear_2stage, delta = 10, expo = TRUE))

knots <- as.numeric(quantile(
  dat$dose[dat$dose > 0],
  probs = c(0.10, 0.50, 0.90),
  na.rm = TRUE
))
if (length(unique(knots)) < 3) {
  stop("Spline knots are not distinct; revise the knot specification.")
}

spline_2stage <- dosresmeta(
  formula = logrr ~ rms::rcs(dose, knots),
  id = study,
  type = type,
  se = se,
  covariance = "gl",
  cases = cases,
  n = n,
  data = dat,
  method = "reml",
  proc = "2stage"
)
cat("\nRestricted cubic spline two-stage model\n")
print(summary(spline_2stage))

newdata <- data.frame(
  dose = seq(min(dat$dose), max(dat$dose), length.out = 100)
)
pred <- predict(spline_2stage, newdata = newdata, expo = TRUE)
plot(
  pred$dose, pred$pred,
  type = "l",
  xlab = "Dose (synthetic units)",
  ylab = "Relative rate",
  ylim = range(c(pred$ci.lb, pred$ci.ub), na.rm = TRUE)
)
lines(pred$dose, pred$ci.lb, lty = 2)
lines(pred$dose, pred$ci.ub, lty = 2)
rug(dat$dose)

# Inspect coefficient names before specifying a joint nonlinearity test.
# The nonlinear coefficient indices depend on the spline basis and model.
print(names(coef(spline_2stage)))
cat("\nSpecify and document a joint Wald test after confirming coefficient names.\n")

linear_1stage <- dosresmeta(
  formula = logrr ~ dose,
  id = study,
  type = type,
  se = se,
  covariance = "gl",
  cases = cases,
  n = n,
  data = dat,
  method = "reml",
  proc = "1stage"
)
cat("\nLinear one-stage model\n")
print(summary(linear_1stage))

cat("\nSession information\n")
print(sessionInfo())
