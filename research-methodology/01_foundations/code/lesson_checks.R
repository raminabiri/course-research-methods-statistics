# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M01-L01\n")
print(c(share=60/100,other=100-60))
cat("M01-L02\n")
prior <- .2
odds <- prior/(1-prior)
after <- odds*4
print(c(odds=odds,updated=after,probability=after/(1+after)))
cat("M01-L03 and M01-L04\n")
bounds <- function(n,yes,unknown) {
  stopifnot(n>unknown,yes>=0,unknown>=0,yes+unknown<=n)
  c(known=n-unknown,among_known=yes/(n-unknown),lower=yes/n,upper=(yes+unknown)/n)
}
print(rbind(first=bounds(100,68,10),second=bounds(50,30,5)))
monthly <- 40*.5*.6
print(c(monthly=monthly,months=ceiling(120/monthly),offer=36/50,usual=29/50,difference=(36-29)/50))
stopifnot(after==1,monthly==12)
