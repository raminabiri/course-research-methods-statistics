# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2035)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), approval=flag(), started=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(approval,started)))
print(subset(d,approval != started))

