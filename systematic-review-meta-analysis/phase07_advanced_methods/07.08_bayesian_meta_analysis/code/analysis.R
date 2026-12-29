library(bayesmeta)
d <- read.csv("data/bayes_synthetic.csv")
for(s in c(.2,.5,1)){
 m <- bayesmeta(y=d$yi,sigma=d$sei,labels=d$study,
  mu.prior.mean=0,mu.prior.sd=1.5,
  tau.prior=function(t) ifelse(t>=0,2*dnorm(t,0,s),0))
 print(m)
 print(m$pposterior(mu=0))
}
print(sessionInfo())

