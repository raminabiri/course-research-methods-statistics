library(metafor)
d <- read.csv("data/dependent_synthetic.csv")
d$study <- factor(d$study)
d$outcome <- factor(d$outcome)
makeV <- function(rho) {
 V <- diag(d$vi)
 for(i in split(seq_len(nrow(d)),d$study)){
  V[i,i] <- rho*outer(sqrt(d$vi[i]),sqrt(d$vi[i]))
  V[cbind(i,i)] <- d$vi[i]
 }
 stopifnot(min(eigen(V,symmetric=TRUE)$values)>0)
 V
}
for(rho in c(0,.3,.6,.9)){
 m <- rma.mv(yi,V=makeV(rho),random=~1|study/effect,data=d,method="REML")
 print(summary(m))
}
mv <- rma.mv(yi,V=makeV(.5),mods=~0+outcome,random=~outcome|study,struct="UN",data=d)
print(summary(mv))
print(sessionInfo())

