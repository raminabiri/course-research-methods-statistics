# M09-L01 پرونده‌های ساختگی برای تمرین وارسی مستندات
d <- read.csv("09_ethics_integrity/code/synthetic.csv")
stopifnot(!anyDuplicated(d$id),!anyNA(d),is.logical(d$approval),is.logical(d$started))
started <- subset(d,started)
review <- subset(started,!approval)
print(c(total=nrow(d),started=nrow(started),review=nrow(review)))
print(review)
stopifnot(nrow(started)==9,nrow(review)==4)
