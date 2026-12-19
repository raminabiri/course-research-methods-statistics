# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2027)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), population=flag(), outcome=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(population,outcome)))
print(subset(d,population != outcome))

