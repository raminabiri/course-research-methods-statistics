# P3-M25 — Reproducible robvis workflow
# This script demonstrates the package's built-in RoB 2 example data.
# It does not perform risk-of-bias assessment.

# 1. Install once if needed
if (!requireNamespace("robvis", quietly = TRUE)) {
  install.packages("robvis")
}

library(robvis)
library(ggplot2)

# 2. Record software version and supported templates
packageVersion("robvis")
rob_tools()

# 3. Load example data shipped with robvis
data("data_rob2", package = "robvis")
str(data_rob2)
head(data_rob2)

# 4. Basic structural checks
stopifnot(ncol(data_rob2) == 8L)
stopifnot(!anyDuplicated(data_rob2[[1]]))
stopifnot(!anyNA(data_rob2))

# 5. Traffic-light plot
p_traffic <- rob_traffic_light(
  data = data_rob2,
  tool = "ROB2",
  colour = "colourblind",
  psize = 3
)

print(p_traffic)

# 6. Summary plot: equal contribution from each study
p_summary <- rob_summary(
  data = data_rob2,
  tool = "ROB2",
  overall = TRUE,
  weighted = FALSE,
  colour = "colourblind"
)

print(p_summary)

# 7. Save publication-resolution files
ggsave(
  filename = "rob2_traffic_light.png",
  plot = p_traffic,
  width = 12,
  height = 7,
  units = "in",
  dpi = 300
)

ggsave(
  filename = "rob2_summary.png",
  plot = p_summary,
  width = 10,
  height = 6,
  units = "in",
  dpi = 300
)

# 8. Example of importing a real CSV (uncomment and adapt)
# rob2_data <- read.csv(
#   "data/rob2_assessments.csv",
#   header = TRUE,
#   stringsAsFactors = FALSE,
#   check.names = FALSE
# )
#
# Expected order:
# Study, D1, D2, D3, D4, D5, Overall, Weight
#
# Do not calculate Overall by averaging domain judgements.
# Copy the overall judgement from the completed RoB 2 assessment.
#
# p_real <- rob_traffic_light(
#   data = rob2_data,
#   tool = "ROB2",
#   colour = "colourblind"
# )
#
# ggsave("rob2_real_data.png", p_real, width = 12, height = 7, dpi = 300)

# IMPORTANT:
# Current robvis templates documented for version 0.3.1:
# ROB2, ROBINS-I, QUADAS-2, ROB1.
# There is no dedicated template for QUADAS-3, QUIPS, ROBINS-E,
# PROBAST, or PROBAST+AI. Do not mislabel these as supported.
