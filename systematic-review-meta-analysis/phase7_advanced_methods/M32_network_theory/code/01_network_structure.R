# P7-M32: describe and plot a treatment network
# The accompanying edge list is synthetic and is not clinical evidence.

if (!requireNamespace("netmeta", quietly = TRUE)) {
  stop("Install the 'netmeta' package before running this script.")
}

cat("netmeta version:", as.character(utils::packageVersion("netmeta")), "\n")
cat("R version:", R.version.string, "\n")

data_file <- file.path("code", "data", "nma_edges_synthetic.csv")
if (!file.exists(data_file)) {
  data_file <- file.path("data", "nma_edges_synthetic.csv")
}
edges <- read.csv(data_file, stringsAsFactors = FALSE)

required_cols <- c("study", "treat1", "treat2")
if (!all(required_cols %in% names(edges))) {
  stop("The edge list must contain: ", paste(required_cols, collapse = ", "))
}
if (anyNA(edges[, required_cols])) {
  stop("Study and treatment labels must not be missing.")
}
if (any(edges$treat1 == edges$treat2)) {
  stop("A comparison cannot connect a treatment to itself.")
}

treatments <- sort(unique(c(edges$treat1, edges$treat2)))
n_studies <- length(unique(edges$study))

cat("Number of treatment nodes:", length(treatments), "\n")
cat("Number of study-level comparisons:", nrow(edges), "\n")
cat("Number of unique studies:", n_studies, "\n")
cat("Treatment nodes:", paste(treatments, collapse = ", "), "\n")

nc <- netmeta::netconnection(
  treat1 = edges$treat1,
  treat2 = edges$treat2,
  studlab = edges$study
)
print(nc)
cat("Number of subnetworks:", nc$n.subnets, "\n")

# This graph does not test transitivity or consistency and estimates no effects.
netmeta::netgraph(nc)

cat("\nSession information:\n")
print(sessionInfo())
