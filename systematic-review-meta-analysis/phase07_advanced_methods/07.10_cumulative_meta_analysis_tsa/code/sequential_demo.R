# Educational canonical normal model, NOT clinical TSA.
set.seed(710)
t <- seq(.125,1,by=.125)
sim <- function(B){
 increments <- matrix(rnorm(B*length(t)),B)
 increments <- sweep(increments,2,sqrt(diff(c(0,t))),"*")
 for(j in 2:length(t)) increments[,j] <- increments[,j]+increments[,j-1]
 sweep(increments,2,sqrt(t),"/")
}
z <- sim(100000)
cval <- unname(quantile(apply(abs(sweep(z,2,sqrt(t),"*")),1,max),.95))
boundary <- cval/sqrt(t)
z2 <- sim(100000)
cross <- rowSums(sweep(abs(z2),2,boundary,">"))>0
print(c(c=cval,FWER=mean(cross),MCSE=sqrt(mean(cross)*(1-mean(cross))/length(cross))))
print(data.frame(t,boundary,alpha_spent_OBF=2*pnorm(-qnorm(.975)/sqrt(t))))
ris <- function(pc,rrr,power=.8,alpha=.05,D2=0){
 stopifnot(pc>0,pc<1,rrr>0,rrr<1,D2>=0,D2<1)
 pt <- pc*(1-rrr); p <- (pc+pt)/2
 n <- ceiling((qnorm(1-alpha/2)*sqrt(2*p*(1-p))+qnorm(power)*sqrt(pc*(1-pc)+pt*(1-pt)))^2/(pc-pt)^2)
 c(RIS=2*n,DARIS=2*ceiling(n/(1-D2)))
}
print(ris(.2,.25,D2=.3))
cp <- function(z,I,Itarget,delta,cfinal=qnorm(.975)){
 stopifnot(I>0,I<Itarget)
 pnorm((z*sqrt(I)+delta*(Itarget-I)-cfinal*sqrt(Itarget))/sqrt(Itarget-I))
}
print(cp(1.5,50,200,.2))
print(sessionInfo())
