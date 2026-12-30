library(brms)
d <- read.csv("data/bayes_synthetic.csv")
stopifnot(all(c("study","yi","sei") %in% names(d)), all(is.finite(d$yi)), all(is.finite(d$sei)), all(d$sei>0), !anyDuplicated(d$study))
fit <- brm(yi | se(sei, sigma=FALSE) ~ 1 + (1|study),
 data=d, family=gaussian(),
 prior=c(prior(normal(0,1.5),class=Intercept),prior(normal(0,.5),class=sd)),
 chains=4,iter=4000,seed=708,control=list(adapt_delta=.95))
print(summary(fit))
print(posterior::summarise_draws(posterior::as_draws_array(fit)))
np <- nuts_params(fit)
print(sum(np$Parameter=="divergent__" & np$Value==1))
dir.create("outputs",showWarnings=FALSE)
pdf("outputs/brms_ppc.pdf")
print(pp_check(fit))
dev.off()
saveRDS(fit,"outputs/brms_fit.rds")
sessionInfo()
