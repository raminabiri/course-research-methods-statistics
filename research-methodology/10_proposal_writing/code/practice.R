# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2036)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), required=flag(), attached=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(required,attached)))
print(subset(d,required != attached))

