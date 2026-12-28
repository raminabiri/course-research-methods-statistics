# Initial structural audit for a GBD Results CSV export.
# Usage:
#   Rscript code/01_import_audit.R data/raw/gbd_export.csv
#   Rscript code/01_import_audit.R data/raw/gbd_export.csv outputs/audit/my_run
#
# This script flags structural issues. It does not validate GBD estimates.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) < 1 || length(args) > 2) {
  stop("Usage: Rscript code/01_import_audit.R input.csv [output_directory]")
}
input_file <- args[[1]]
if (!file.exists(input_file)) stop("Input file does not exist: ", input_file)
input_file <- normalizePath(input_file, winslash = "/", mustWork = TRUE)

required_packages <- c("readr", "dplyr")
missing_packages <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]
if (length(missing_packages)) {
  stop("Install required packages: install.packages(c(",
       paste(sprintf("\"%s\"", missing_packages), collapse = ", "), "))")
}

if (length(args) == 2) {
  output_dir <- args[[2]]
} else {
  output_dir <- file.path(
    "outputs", "audit",
    paste0("run_", format(Sys.time(), "%Y%m%d_%H%M%S"))
  )
}
if (dir.exists(output_dir)) {
  stop("Output directory already exists; choose a new path to avoid overwriting: ", output_dir)
}
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
if (!dir.exists(output_dir)) stop("Could not create output directory: ", output_dir)

# Import with readr's normal type detection so parsing issues can be captured.
data <- readr::read_csv(
  input_file,
  show_col_types = FALSE,
  progress = FALSE,
  name_repair = "unique"
)
if (nrow(data) == 0) stop("The CSV contains no data rows.")
if (!("val" %in% names(data))) {
  stop("Required estimate column 'val' is missing. Inspect the actual export schema.")
}
if (!any(c("year", "year_id") %in% names(data))) {
  warning("Neither 'year' nor 'year_id' was found; temporal key validation is limited.")
}
if (!any(c("location_name", "location_id") %in% names(data))) {
  warning("No location field was found; geographic key validation is limited.")
}

parse_issues <- readr::problems(data)

# Convert known numeric fields and record non-empty values that fail conversion.
numeric_candidates <- intersect(
  c("year", "year_id", "val", "lower", "upper", "draw"),
  names(data)
)
conversion_issues <- data.frame(
  column = character(), row = integer(), raw_value = character(),
  stringsAsFactors = FALSE
)
for (nm in numeric_candidates) {
  raw <- data[[nm]]
  converted <- suppressWarnings(as.numeric(as.character(raw)))
  bad <- !is.na(raw) & nzchar(trimws(as.character(raw))) & is.na(converted)
  if (any(bad)) {
    conversion_issues <- rbind(
      conversion_issues,
      data.frame(
        column = nm,
        row = which(bad),
        raw_value = as.character(raw[bad]),
        stringsAsFactors = FALSE
      )
    )
  }
  data[[nm]] <- converted
}

# Build the duplicate key from dimensions. Prefer stable numeric IDs over
# display labels; using both ID and name could conceal duplicates when labels
# differ for the same underlying category.
dimension_pairs <- list(
  measure = c("measure_id", "measure_name"),
  location = c("location_id", "location_name"),
  sex = c("sex_id", "sex_name"),
  age = c("age_id", "age_name"),
  cause = c("cause_id", "cause_name"),
  risk = c("rei_id", "rei_name"),
  metric = c("metric_id", "metric_name"),
  year = c("year_id", "year")
)
key_columns <- unlist(lapply(dimension_pairs, function(candidates) {
  available <- intersect(candidates, names(data))
  if (length(available)) available[[1]] else character(0)
}), use.names = FALSE)
if ("draw" %in% names(data)) key_columns <- c(key_columns, "draw")
if (length(key_columns) < 2) {
  warning("Too few dimension fields are available to construct a reliable duplicate key.")
}

if (length(key_columns) >= 2) {
  duplicate_keys <- data |>
    dplyr::group_by(dplyr::across(dplyr::all_of(key_columns))) |>
    dplyr::summarise(n = dplyr::n(), .groups = "drop") |>
    dplyr::filter(n > 1)
} else {
  duplicate_keys <- data.frame(note = character())
}

# Check uncertainty bounds only when all three columns are present.
if (all(c("val", "lower", "upper") %in% names(data))) {
  invalid_ui <- data |>
    dplyr::mutate(
      audit_issue = dplyr::case_when(
        is.na(val) | is.na(lower) | is.na(upper) ~ "missing_estimate_or_UI",
        lower > upper ~ "lower_greater_than_upper",
        val < lower | val > upper ~ "estimate_outside_UI",
        TRUE ~ NA_character_
      )
    ) |>
    dplyr::filter(!is.na(audit_issue))
} else {
  invalid_ui <- data.frame(note = character())
  warning("One or more of val/lower/upper are absent; UI checks were skipped.")
}

missing_summary <- data.frame(
  column = names(data),
  missing_n = vapply(data, function(x) sum(is.na(x)), integer(1)),
  stringsAsFactors = FALSE
)
negative_estimates <- if ("val" %in% names(data)) {
  data[!is.na(data$val) & data$val < 0, , drop = FALSE]
} else {
  data.frame()
}

# Save audit outputs in a new directory. The raw input is never modified.
readr::write_csv(data, file.path(output_dir, "imported_data_copy.csv"))
readr::write_csv(parse_issues, file.path(output_dir, "csv_parse_issues.csv"))
readr::write_csv(conversion_issues, file.path(output_dir, "numeric_conversion_issues.csv"))
readr::write_csv(missing_summary, file.path(output_dir, "missing_summary.csv"))
readr::write_csv(duplicate_keys, file.path(output_dir, "duplicate_keys.csv"))
readr::write_csv(invalid_ui, file.path(output_dir, "invalid_ui_rows.csv"))
readr::write_csv(negative_estimates, file.path(output_dir, "negative_estimates_flagged.csv"))
writeLines(names(data), file.path(output_dir, "column_names.txt"))

report <- c(
  "GBD CSV structural audit",
  paste("Input:", input_file),
  paste("Output directory:", normalizePath(output_dir, winslash = "/", mustWork = TRUE)),
  paste("Rows:", nrow(data)),
  paste("Columns:", ncol(data)),
  paste("Key columns:", paste(key_columns, collapse = ", ")),
  paste("CSV parse issues:", nrow(parse_issues)),
  paste("Numeric conversion issues:", nrow(conversion_issues)),
  paste("Duplicate key combinations:", nrow(duplicate_keys)),
  paste("Rows with invalid UI:", nrow(invalid_ui)),
  paste("Negative estimates flagged:", nrow(negative_estimates)),
  paste("Audit date:", Sys.Date()),
  "",
  "No rows were automatically deleted or corrected.",
  "This is a structural audit only; it does not validate the scientific correctness of estimates."
)
writeLines(report, file.path(output_dir, "audit_summary.txt"))
message("Audit outputs written to: ", normalizePath(output_dir, winslash = "/", mustWork = TRUE))
