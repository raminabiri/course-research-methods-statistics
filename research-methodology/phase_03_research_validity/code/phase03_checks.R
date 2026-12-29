# Run from phase_03_research_validity directory
d <- read.csv("data/antibiotic_strata.csv")
d$risk <- d$events/d$n
a <- subset(d,treatment=="A")
b <- subset(d,treatment=="B")
crude <- (sum(a$events)/sum(a$n))/(sum(b$events)/sum(b$n))
r1 <- mean(a$risk); r0 <- mean(b$risk)
stopifnot(isTRUE(all.equal(crude,34/26)),isTRUE(all.equal(r1,.25)),isTRUE(all.equal(r0,.35)))
print(c(crude_RR=crude,standardized_RR=r1/r0,RD=r1-r0))
mh <- (20*90/200+40*75/200)/(80*10/200+60*25/200)
stopifnot(abs(mh-24/11.5)<1e-10)
p <- (0.3+0.95-1)/(0.9+0.95-1)
print(c(MH_OR=mh,corrected_prevalence=p,FWER=1-.95^10))
g <- expand.grid(x=0:20,y=0:10)
g$RD <- (g$x-g$y-10)/100
stopifnot(all.equal(range(g$RD),c(-.2,.1)))
print(range(g$RD))
