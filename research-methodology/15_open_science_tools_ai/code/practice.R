# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2026)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), runs=flag(), matches=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(runs,matches)))
print(subset(d,runs != matches))
