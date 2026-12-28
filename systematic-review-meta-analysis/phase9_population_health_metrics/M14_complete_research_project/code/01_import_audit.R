# Initial audit for a GBD Results CSV export
# Usage: Rscript code/01_import_audit.R data/raw/gbd_export.csv

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1) {
  stop("Usage: Rscript code/01_import_audit.R path/to/gbd_export.csv")
}

input_file <- args[[1]]
if (!file.exists(input_file)) {
  stop("Input file does not exist: ", input_file)
}

required_packages <- c("readr", "dplyr")
missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]
if (length(missing_packages) > 0) {
  stop(
    "Install required packages first: ",
    paste(missing_packages, collapse = ", ")
  )
}

library(readr)
library(dplyr)

data <- read_csv(input_file, show_col_types = FALSE, progress = FALSE)

required_columns <- c(
  "measure_name", "location_name", "sex_name", "age_name",
  "cause_name", "metric_name", "year", "val", "upper", "lower"
)

missing_columns <- setdiff(required_columns, names(data))
if (length(missing_columns) > 0) {
  stop(
    "Required columns are missing: ",
    paste(missing_columns, collapse = ", "),
    ". Inspect the actual export schema before adapting this script."
  )
}

# Convert numeric fields explicitly; parsing problems remain visible in the report.
data <- data %>%
  mutate(
    year = suppressWarnings(as.integer(year)),
    val = suppressWarnings(as.numeric(val)),
    lower = suppressWarnings(as.numeric(lower)),
    upper = suppressWarnings(as.numeric(upper))
  )

# Build a composite key from the dimensions present in the export.
key_candidates <- c(
  "measure_name", "location_name", "sex_name", "age_name",
  "cause_name", "metric_name", "year"
)
key_columns <- key_candidates[key_candidates %in% names(data)]

duplicates <- data %>%
  group_by(across(all_of(key_columns))) %>%
  filter(n() > 1) %>%
  ungroup()

invalid_ui <- data %>%
  filter(
    !is.na(lower), !is.na(val), !is.na(upper),
    lower > val | val > upper
  )

missing_summary <- data %>%
  summarise(across(all_of(required_columns), ~ sum(is.na(.x)))) %>%
  tidyr::pivot_longer(
    cols = everything(),
    names_to = "column",
    values_to = "missing_n"
  )

# Create output directories without overwriting the raw input.
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/audit", recursive = TRUE, showWarnings = FALSE)

write_csv(data, "data/processed/gbd_audited.csv")
write_csv(duplicates, "outputs/audit/duplicate_rows.csv")
write_csv(invalid_ui, "outputs/audit/invalid_ui_rows.csv")
write_csv(missing_summary, "outputs/audit/missing_summary.csv")

report_lines <- c(
  "GBD CSV initial audit",
  paste("Input:", normalizePath(input_file, winslash = "/", mustWork = TRUE)),
  paste("Rows:", nrow(data)),
  paste("Columns:", ncol(data)),
  paste("Duplicate rows flagged:", nrow(duplicates)),
  paste("Rows with invalid UI ordering:", nrow(invalid_ui)),
  paste("Audit date:", Sys.Date()),
  "",
  "This is a structural audit only. It does not validate GBD estimates."
)
writeLines(report_lines, "outputs/audit/audit_summary.txt")

message("Audit completed. Review all flagged rows; none were automatically removed.")
