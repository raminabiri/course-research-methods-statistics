# P7-M31: Bivariate Reitsma model
# Educational script. The accompanying data are synthetic.

required <- c("mada")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  stop("Install required package(s): ", paste(missing, collapse = ", "))
}

cat("mada version:", as.character(utils::packageVersion("mada")), "\n")
cat("R version:", R.version.string, "\n")

data_file <- file.path("code", "data", "dta_bivariate_synthetic.csv")
if (!file.exists(data_file)) {
  # Also allow execution from inside the code directory.
  data_file <- file.path("data", "dta_bivariate_synthetic.csv")
}
dta <- read.csv(data_file, stringsAsFactors = FALSE)

required_cols <- c("study", "TP", "FN", "FP", "TN")
if (!all(required_cols %in% names(dta))) {
  stop("Input must contain: ", paste(required_cols, collapse = ", "))
}

counts <- as.matrix(dta[, c("TP", "FN", "FP", "TN")])
if (anyNA(counts) || any(!is.finite(counts))) {
  stop("Counts contain missing or non-finite values.")
}
if (any(counts < 0) || any(counts != floor(counts))) {
  stop("All 2x2 cell counts must be non-negative integers.")
}
if (any(rowSums(counts) == 0)) {
  stop("A study has zero total participants.")
}
if (any(dta$TP + dta$FN == 0) || any(dta$FP + dta$TN == 0)) {
  stop("Each study needs at least one target-positive and one target-negative participant.")
}

dta$sensitivity <- with(dta, TP / (TP + FN))
dta$specificity <- with(dta, TN / (TN + FP))
dta$fpr <- 1 - dta$specificity

cat("\nStudy-level descriptive estimates (not pooled):\n")
print(dta[, c("study", "TP", "FN", "FP", "TN",
              "sensitivity", "specificity", "fpr")])

# Reitsma bivariate random-effects model.
# The default continuity correction is explicitly reported here.
fit <- mada::reitsma(
  data = dta,
  TP = "TP",
  FN = "FN",
  FP = "FP",
  TN = "TN",
  correction = 0.5,
  correction.control = "all",
  method = "reml"
)

cat("\nModel summary:\n")
print(summary(fit))

# The plot is a diagnostic aid; it does not replace convergence checks
# or critical assessment of clinical heterogeneity.
plot(fit)

cat("\nSession information:\n")
print(sessionInfo())
