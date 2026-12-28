# P7-M30 — DTA descriptive analysis
# Run from the M30_diagnostic_accuracy directory:
# source("code/01_dta_descriptive.R")
# The CSV dataset is synthetic and for teaching only.

if (!requireNamespace("mada", quietly = TRUE)) {
  install.packages("mada")
}

dta <- read.csv(
  file.path("code", "data", "dta_synthetic.csv"),
  stringsAsFactors = FALSE
)

count_vars <- c("TP", "FN", "FP", "TN")
stopifnot(all(count_vars %in% names(dta)))
stopifnot(all(vapply(dta[count_vars], is.numeric, logical(1))))
stopifnot(all(as.matrix(dta[count_vars]) >= 0))
stopifnot(all(as.matrix(dta[count_vars]) == round(as.matrix(dta[count_vars]))))
stopifnot(!any(rowSums(dta[count_vars]) == 0))

# Descriptive study-level measures; these are not pooled estimates.
dta$Sensitivity <- with(dta, TP / (TP + FN))
dta$Specificity <- with(dta, TN / (TN + FP))
dta$LR_positive <- with(dta, Sensitivity / (1 - Specificity))
dta$LR_negative <- with(dta, (1 - Sensitivity) / Specificity)
dta$DOR <- with(dta, (TP * TN) / (FP * FN))

print(
  dta[, c("study_id", "TP", "FN", "FP", "TN",
          "Sensitivity", "Specificity",
          "LR_positive", "LR_negative", "DOR")],
  row.names = FALSE
)

# mada accepts the 2x2 cell counts and a names field for study labels.
dta_mada <- dta[, count_vars]
dta_mada$names <- dta$study_id

desc <- mada::madad(dta_mada)
print(desc)

out_dir <- file.path("code", "outputs")
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

png(file.path(out_dir, "forest_sensitivity.png"),
    width = 1400, height = 1000, res = 150)
mada::forest(desc, type = "sens")
dev.off()

png(file.path(out_dir, "forest_specificity.png"),
    width = 1400, height = 1000, res = 150)
mada::forest(desc, type = "spec")
dev.off()

# A univariate DOR model is shown for comparison only.
# It does not replace the bivariate/HSROC model taught in P7-M31.
fit_dor <- mada::madauni(
  dta_mada,
  type = "DOR",
  method = "DSL"
)
print(summary(fit_dor))

png(file.path(out_dir, "forest_dor_univariate.png"),
    width = 1400, height = 1000, res = 150)
mada::forest(fit_dor)
dev.off()

write.csv(
  dta,
  file.path(out_dir, "dta_synthetic_descriptive_results.csv"),
  row.names = FALSE
)
