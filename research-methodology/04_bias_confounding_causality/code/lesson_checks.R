# سناریوهای ساختگی درس‌ها
cat("M04-L01\n")
print(c(full=25/50-30/150,respondents=5/(5+25)-30/150))
cat("M04-L02\n")
compare <- function(a,na,b,nb) {
  stopifnot(all(na>0 & nb>0),all(a<=na & b<=nb))
  x <- a/na
  y <- b/nb
  rates <- rbind(stratum1=c(x[1],y[1]),stratum2=c(x[2],y[2]),
                 crude=c(sum(a)/sum(na),sum(b)/sum(nb)),equal=c(mean(x),mean(y)))
  colnames(rates) <- c("A","B")
  cbind(rates,difference=rates[,1]-rates[,2],ratio=rates[,1]/rates[,2])
}
print(compare(c(4,160),c(200,800),c(8,20),c(800,200)))
first <- compare(c(24,12),c(80,20),c(4,40),c(20,80))
second <- compare(c(32,18),c(80,20),c(6,64),c(20,80))
print(first)
print(second)
stopifnot(all(abs(first[,"difference"]-c(.1,.1,-.08,.1))<1e-10),
          all(abs(second[,"difference"]-c(.1,.1,-.2,.1))<1e-10))
cat("M04-L04\n")
print(c(source=mean(c(.2,.05)),target=weighted.mean(c(.2,.05),c(.2,.8))))
