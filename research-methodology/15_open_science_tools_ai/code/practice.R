# ساختگی — از پوشهٔ ماژول اجرا کنید
set.seed(2041)
flag <- function() sample(c(FALSE, TRUE), 24, replace=TRUE)
d <- data.frame(id=seq_len(24), runs=flag(), matches=flag())
d$matches[!d$runs] <- NA
write.csv(d,"code/synthetic.csv",row.names=FALSE)
print(with(d,table(runs,matches,useNA="ifany")))
print(subset(d,runs != matches))
print(with(d, c(success=mean(runs),match_if_run=mean(matches[runs]),overall=mean(runs & matches))))
