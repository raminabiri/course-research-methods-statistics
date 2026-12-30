# Run from phase directory: Rscript scripts/validate_capstone.R
e <- read.csv("data/epidemiology.csv")
l <- read.csv("data/laboratory.csv")
d <- read.csv("data/diagnostic.csv")
t <- read.csv("data/trial.csv")
p <- sum(e$resistant)/sum(e$total)
n <- sum(e$total); z <- qnorm(.975)
ci <- (p+z^2/(2*n)+c(-1,1)*z*sqrt(p*(1-p)/n+z^2/(4*n^2)))/(1+z^2/n)
dif <- l$B-l$A
loa <- mean(dif)+c(-1,1)*1.96*sd(dif)
tp <- sum(d$count[d$index==1 & d$reference==1])
fn <- sum(d$count[d$index==0 & d$reference==1])
tn <- sum(d$count[d$index==0 & d$reference==0])
fp <- sum(d$count[d$index==1 & d$reference==0])
se <- tp/(tp+fn); sp <- tn/(tn+fp)
r <- t$completed/t$total
rd <- r[1]-r[2]
rdci <- rd+c(-1,1)*1.96*sqrt(sum(r*(1-r)/t$total))
stopifnot(abs(p-.3)<1e-10,abs(mean(dif)-1)<1e-10,abs(se-.84)<1e-10,abs(sp-.82)<1e-10,abs(rd-.14)<1e-10)
print(list(prevalence=p,wilson=ci,bias=mean(dif),loa=loa,sensitivity=se,specificity=sp,rd=rd,rdci=rdci))
print(power.prop.test(p1=.58,p2=.72,power=.8))
