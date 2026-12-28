# P2-M09B: Continuous effect sizes with metafor
# Install once if needed:
# install.packages("metafor")

library(metafor)

dat <- data.frame(
  study = c("A", "B", "C"),
  n1i = c(40, 55, 32),
  m1i = c(18.0, 16.2, 21.1),
  sd1i = c(6.0, 5.4, 7.2),
  n2i = c(40, 53, 34),
  m2i = c(22.0, 19.0, 23.0),
  sd2i = c(8.0, 6.0, 7.8)
)

# Mean differences in the original outcome units
md <- escalc(
  measure = "MD",
  m1i = m1i, sd1i = sd1i, n1i = n1i,
  m2i = m2i, sd2i = sd2i, n2i = n2i,
  data = dat
)

# Standardized mean differences
smd <- escalc(
  measure = "SMD",
  m1i = m1i, sd1i = sd1i, n1i = n1i,
  m2i = m2i, sd2i = sd2i, n2i = n2i,
  data = dat
)

print(md[, c("study", "yi", "vi")])
print(smd[, c("study", "yi", "vi")])

# Approximate study-level normal confidence intervals
smd$sei <- sqrt(smd$vi)
smd$ci.lb <- smd$yi - qnorm(0.975) * smd$sei
smd$ci.ub <- smd$yi + qnorm(0.975) * smd$sei
print(smd[, c("study", "yi", "sei", "ci.lb", "ci.ub")])

# Change-score SD from pre/post SDs and an assumed correlation
sd_pre <- 12
sd_post <- 10
r_pre_post <- 0.50
sd_change <- sqrt(sd_pre^2 + sd_post^2 -
                  2 * r_pre_post * sd_pre * sd_post)
print(sd_change)

# Sensitivity analysis across plausible correlations
r_values <- c(0.20, 0.50, 0.80)
sd_changes <- sqrt(sd_pre^2 + sd_post^2 -
                   2 * r_values * sd_pre * sd_post)
data.frame(r = r_values, sd_change = sd_changes)
