library(metafor)
library(clubSandwich)
d <- read.csv("../07.06_multilevel_multivariate/data/dependent_synthetic.csv")
for(rho in c(0,.3,.6,.9)){
 V <- diag(d$vi)
 for(i in split(seq_len(nrow(d)),d$study)){
  V[i,i] <- rho*outer(sqrt(d$vi[i]),sqrt(d$vi[i]))
  V[cbind(i,i)] <- d$vi[i]
 }
 m <- rma.mv(yi,V=V,mods=~factor(outcome),random=~1|study/effect,data=d)
 print(coef_test(m,vcov="CR2",cluster=d$study,test="Satterthwaite"))
 print(conf_int(m,vcov="CR2",cluster=d$study))
}
print(sessionInfo())

