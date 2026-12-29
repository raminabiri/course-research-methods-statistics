# Run from phase-01-foundations directory. Synthetic teaching data only.
d <- read.csv("project_data.csv")
stopifnot(all(d$patient_days > 0), all(d$dot >= 0),
          !anyDuplicated(d$ward_id))
d$rate <- 1000*d$dot/d$patient_days
g <- aggregate(cbind(dot,patient_days) ~ group, d, sum)
g$rate <- 1000*g$dot/g$patient_days
i <- g$rate[g$group == "intervention"]
c0 <- g$rate[g$group == "control"]
stopifnot(length(i)==1, length(c0)==1, c0>0)
print(d)
print(g)
print(c(rate_difference=i-c0,rate_ratio=i/c0))
stopifnot(isTRUE(all.equal(i,400)),isTRUE(all.equal(c0,500)),
          isTRUE(all.equal(i/c0,0.8)))
# Descriptive only: no patient-level inference or clinical claim.
