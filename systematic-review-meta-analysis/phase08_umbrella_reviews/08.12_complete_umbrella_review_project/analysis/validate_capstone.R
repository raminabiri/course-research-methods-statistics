# Phase 08.12 — structural validation and CCA
# Run from the 08.12 project directory:
# Rscript analysis/validate_capstone.R
# Base R only. All input records in this package are synthetic.

required_files <- c(
  "data/review_registry.csv",
  "data/report_registry.csv",
  "data/primary_study_registry.csv",
  "data/review_study_links.csv",
  "data/outcome_registry.csv",
  "data/review_effects_synthetic.csv"
)
missing_files <- required_files[!file.exists(required_files)]
if (length(missing_files) > 0) {
  stop("Missing required files: ", paste(missing_files, collapse = ", "))
}

reviews <- read.csv(required_files[1], stringsAsFactors = FALSE)
reports <- read.csv(required_files[2], stringsAsFactors = FALSE)
studies <- read.csv(required_files[3], stringsAsFactors = FALSE)
links <- read.csv(required_files[4], stringsAsFactors = FALSE)
outcomes <- read.csv(required_files[5], stringsAsFactors = FALSE)
effects <- read.csv(required_files[6], stringsAsFactors = FALSE)

# Reject missing headers, empty tables and blank required values before key checks.
validate_table <- function(dat, required, label) {
  missing <- setdiff(required, names(dat))
  if (length(missing)) stop(label, ": missing columns: ", paste(missing, collapse = ", "))
  if (nrow(dat) == 0L) stop(label, ": empty table.")
  for (field in required) {
    if (anyNA(dat[[field]]) || any(trimws(as.character(dat[[field]])) == "")) {
      stop(label, ": missing or blank ", field)
    }
  }
  if (!all(dat$Data_Status == "SYNTHETIC")) stop(label, ": non-synthetic data.")
}
validate_table(reviews, c("Review_ID", "Data_Status"), "reviews")
validate_table(reports, c("Report_ID", "Review_ID", "Data_Status"), "reports")
validate_table(studies, c("Study_ID", "Data_Status"), "studies")
validate_table(links, c("Review_ID", "Study_ID", "Outcome_ID", "Source_Report_ID", "Membership", "Data_Status"), "links")
validate_table(outcomes, c("Outcome_ID", "Effect_Measure", "Direction", "Definition", "Time_Window", "Data_Status"), "outcomes")
validate_table(effects, c("Estimate_ID", "Review_ID", "Report_ID", "Outcome_ID", "Comparison_ID", "Timepoint", "Effect_Measure", "Estimate", "CI_Lower", "CI_Upper", "SE_Log_Estimate", "Data_Status"), "effects")
if (anyDuplicated(links[c("Review_ID", "Study_ID", "Outcome_ID")])) stop("Duplicate Review-Study-Outcome membership.")
# The complete synthetic positive-membership list is sparse by design.
# Unlisted combinations within an outcome's represented reviews/studies are assumed absent here only.
if (!all(links$Membership == 1)) stop("Sparse positive-membership input requires Membership=1.")

stopifnot(!anyDuplicated(reviews$Review_ID))
stopifnot(!anyDuplicated(reports$Report_ID))
stopifnot(!anyDuplicated(studies$Study_ID))
stopifnot(!anyDuplicated(outcomes$Outcome_ID))
stopifnot(!anyDuplicated(effects$Estimate_ID))
stopifnot(all(reports$Review_ID %in% reviews$Review_ID))
stopifnot(all(links$Review_ID %in% reviews$Review_ID))
stopifnot(all(links$Study_ID %in% studies$Study_ID))
stopifnot(all(links$Source_Report_ID %in% reports$Report_ID))
# Each membership row must reference a report belonging to the same review.
report_review <- setNames(reports$Review_ID, reports$Report_ID)
stopifnot(all(unname(report_review[links$Source_Report_ID]) == links$Review_ID))
# Keep the synthetic-data boundary explicit across all capstone registries.
stopifnot(all(reviews$Data_Status == "SYNTHETIC"))
stopifnot(all(reports$Data_Status == "SYNTHETIC"))
stopifnot(all(studies$Data_Status == "SYNTHETIC"))
stopifnot(all(links$Data_Status == "SYNTHETIC"))
stopifnot(all(outcomes$Data_Status == "SYNTHETIC"))
stopifnot(all(effects$Data_Status == "SYNTHETIC"))
stopifnot(all(links$Outcome_ID %in% outcomes$Outcome_ID))
stopifnot(all(effects$Review_ID %in% reviews$Review_ID))
stopifnot(all(effects$Report_ID %in% reports$Report_ID))
# Effect estimates must also point to a report belonging to the stated review.
stopifnot(all(unname(report_review[effects$Report_ID]) == effects$Review_ID))
stopifnot(all(effects$Outcome_ID %in% outcomes$Outcome_ID))
idx <- match(effects$Outcome_ID, outcomes$Outcome_ID)
stopifnot(all(effects$Effect_Measure == outcomes$Effect_Measure[idx]))
stopifnot(all(effects$Timepoint == outcomes$Time_Window[idx]))
for (field in c("Estimate", "CI_Lower", "CI_Upper", "SE_Log_Estimate")) {
  if (!is.numeric(effects[[field]]) || any(!is.finite(effects[[field]])) || any(effects[[field]] <= 0)) stop("Invalid positive numeric RR/SE field: ", field)
}
stopifnot(all(effects$CI_Lower <= effects$Estimate & effects$Estimate <= effects$CI_Upper))

# Build one outcome-specific matrix. Change this value only after documenting
# why the outcome definitions are sufficiently comparable.
selected_outcome <- "OUT01"
links <- links[links$Outcome_ID == selected_outcome, , drop = FALSE]
if (nrow(links) == 0) stop("No membership rows for selected outcome.")


review_ids <- sort(unique(links$Review_ID))
study_ids <- sort(unique(links$Study_ID))
mat <- matrix(0L, nrow = length(review_ids), ncol = length(study_ids),
              dimnames = list(review_ids, study_ids))
for (i in seq_len(nrow(links))) {
  mat[links$Review_ID[i], links$Study_ID[i]] <- links$Membership[i]
}

r <- ncol(mat) # unique primary studies
c <- nrow(mat) # unique reviews
N <- sum(mat)
denom <- r * c - r
if (denom <= 0) stop("CCA undefined: denominator is not positive.")
cca <- 100 * (N - r) / denom

cat("R version:", R.version.string, "\n")
cat("Outcome:", selected_outcome, "\n")
cat("Reviews (c):", c, "\n")
cat("Unique primary studies (r):", r, "\n")
cat("Total review-study occurrences (N):", N, "\n")
cat("Overall CCA (%):", round(cca, 2), "\n")

out_dir <- "generated"
if (!dir.exists(out_dir)) dir.create(out_dir)
write.csv(mat, file.path(out_dir, "overlap_matrix.csv"), row.names = TRUE)

# Pairwise CCA; undefined pairs are reported as NA rather than forced to zero.
pairs <- combn(review_ids, 2, simplify = FALSE)
pair_results <- lapply(pairs, function(pair) {
  sub <- mat[pair, , drop = FALSE]
  union_studies <- colSums(sub) > 0
  sub <- sub[, union_studies, drop = FALSE]
  rr <- ncol(sub)
  cc <- nrow(sub)
  NN <- sum(sub)
  dd <- rr * cc - rr
  value <- if (dd <= 0) NA_real_ else 100 * (NN - rr) / dd
  data.frame(Review_A = pair[1], Review_B = pair[2],
             Unique_Studies = rr, Occurrences = NN, CCA_percent = value)
})
pair_results <- do.call(rbind, pair_results)
write.csv(pair_results, file.path(out_dir, "pairwise_cca.csv"), row.names = FALSE)

cat("Structural validation passed. Inspect generated/ outputs before interpretation.\n")
