# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2040)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), blind=flag(), identified=flag())
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(blind,identified)))
print(subset(d,blind != identified))
print(with(d, c(blind=mean(blind), identified=mean(identified), changed=mean(blind!=identified))))
