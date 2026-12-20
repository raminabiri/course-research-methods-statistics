# M05-L01
scores <- rbind(A=c(time=4,cost=0),B=c(time=0,cost=4))
print(cbind(scores,total=rowSums(scores)))
stopifnot(all(rowSums(scores)==4))
# نمونه‌های ساختگی توافق و تصمیم، از ریشهٔ دوره اجرا شود.
cat("M05-L02\n")
kappa <- function(x) {
  stopifnot(all(dim(x)==c(2,2)),all(x>=0),sum(x)>0)
  p <- x/sum(x)
  observed <- sum(diag(p))
  expected <- sum(rowSums(p)*colSums(p))
  c(observed=observed,expected=expected,
    kappa=if(expected<1) (observed-expected)/(1-expected) else NA_real_)
}
x <- matrix(c(40,10,10,40),2)
y <- matrix(c(80,10,10,0),2)
print(x)
print(y)
print(rbind(balanced=kappa(x),skewed=kappa(y)))
stopifnot(isTRUE(all.equal(unname(kappa(x)),c(.8,.5,.6))),
          isTRUE(all.equal(unname(kappa(y)),c(.8,.82,-1/9))))
cat("M05-L04\n")
reference <- c(20,40,60)
device <- c(24,44,64)
threshold <- 42
changed <- (reference>=threshold)!=(device>=threshold)
print(data.frame(reference,device,difference=device-reference,changed))
print(c(correlation=cor(reference,device),mean_difference=mean(device-reference)))
stopifnot(identical(changed,c(FALSE,TRUE,FALSE)),all(device-reference==4))
