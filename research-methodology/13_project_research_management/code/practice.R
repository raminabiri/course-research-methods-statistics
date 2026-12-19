# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2026)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), submitted=flag(), accepted=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(submitted,accepted)))
print(subset(d,submitted != accepted))
