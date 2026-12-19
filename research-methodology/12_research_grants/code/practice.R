# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2038)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), requested=flag(), allowed=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(requested,allowed)))
print(subset(d,requested != allowed))
print(with(d, mean(allowed[requested])))
