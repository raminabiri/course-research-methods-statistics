# P7-M33: frequentist network meta-analysis
# EDUCATIONAL EXAMPLE ONLY — synthetic data, not clinical evidence.
# This script has not been executed in the authoring environment.

required <- c("meta", "netmeta")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  stop("Install required package(s): ", paste(missing, collapse = ", "))
}

library(netmeta)

cat("R version:", R.version.string, "\n")
cat("meta version:", as.character(packageVersion("meta")), "\n")
cat("netmeta version:", as.character(packageVersion("netmeta")), "\n")

candidate_paths <- c(
  "code/data/nma_continuous_synthetic.csv",
  "systematic-review-meta-analysis/phase7_advanced_methods/M33_network_analysis_ranking/code/data/nma_continuous_synthetic.csv",
  "data/nma_continuous_synthetic.csv"
)
available_paths <- candidate_paths[file.exists(candidate_paths)]
if (length(available_paths) == 0) {
  stop("Could not locate nma_continuous_synthetic.csv. Set the working directory or edit candidate_paths.")
}
data_path <- available_paths[1]
dat <- read.csv(data_path, stringsAsFactors = FALSE, na.strings = c("", "NA"))

if (anyDuplicated(dat$study)) {
  stop("Each row must represent one study; duplicate study IDs were detected.")
}
if (any(is.na(dat$treat1)) || any(is.na(dat$mean1)) ||
    any(is.na(dat$sd1)) || any(is.na(dat$n1))) {
  stop("Required first-arm data are missing.")
}
if (any(dat$n1 <= 1 | dat$sd1 <= 0)) {
  stop("Invalid sample size or standard deviation in arm 1.")
}

dat$n_arms <- 2L + ifelse(is.na(dat$treat3), 0L, 1L)
print(table(dat$n_arms))
print(sort(unique(c(dat$treat1, dat$treat2, dat$treat3))))

pw <- meta::pairwise(
  treat = list(treat1, treat2, treat3),
  mean = list(mean1, mean2, mean3),
  sd = list(sd1, sd2, sd3),
  n = list(n1, n2, n3),
  studlab = study,
  data = dat,
  sm = "MD"
)
print(pw)

nma_re <- netmeta::netmeta(
  pw,
  common = FALSE,
  random = TRUE,
  reference.group = "Control",
  small.values = "desirable",
  prediction = TRUE
)
print(summary(nma_re))

nma_common <- netmeta::netmeta(
  pw,
  common = TRUE,
  random = FALSE,
  reference.group = "Control",
  small.values = "desirable"
)
print(summary(nma_common))

netmeta::netgraph(nma_re)
meta::forest(nma_re)
print(netmeta::netleague(nma_re, digits = 2))

local_split <- netmeta::netsplit(nma_re)
print(local_split)

design_decomp <- netmeta::decomp.design(nma_re)
print(design_decomp)

netmeta::netheat(nma_re)

p_scores <- netmeta::netrank(
  nma_re,
  method = "P-score",
  small.values = "desirable"
)
print(p_scores)

sucra_scores <- netmeta::netrank(
  nma_re,
  method = "SUCRA",
  small.values = "desirable",
  nsim = 10000
)
print(sucra_scores)

rank_probs <- netmeta::rankogram(nma_re)
print(rank_probs)
plot(rank_probs)

writeLines(capture.output(sessionInfo()), "M33_sessionInfo.txt")
