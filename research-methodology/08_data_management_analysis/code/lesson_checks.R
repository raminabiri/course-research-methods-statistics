# داده‌های ساختگی. اجرا از ریشهٔ دوره.
cat("M08-L01\n")
dat <- read.csv("08_data_management_analysis/data/synthetic_followup.csv")
stopifnot(!anyDuplicated(dat$participant_id),nrow(dat)==400)
missing <- is.na(dat$week12_sbp_mmhg)
print(c(hypothetical=32/400,file_missing=sum(missing),file_fraction=mean(missing)))
print(tapply(missing,dat$group,mean))
stopifnot(sum(missing)==21)
print(c(due=120-20,known=60+30,documented=60/90,lower=60/100,upper=(60+10)/100))
file <- "16_capstone_project/workshop/followup.csv"
d <- read.csv(file,na.strings=c("","NA"))
stopifnot(!anyDuplicated(d$case_id),all(d$due %in% 0:1),
          all(is.na(d$completed[d$due==0])),all(na.omit(d$completed) %in% 0:1))
summarize <- function(d) {
  x <- d$completed[d$due==1]
  k <- sum(x==1,na.rm=TRUE)
  unknown <- sum(is.na(x))
  n <- length(x)
  c(due=n,complete=k,unknown=unknown,among_known=if(n>unknown) k/(n-unknown) else NA,
    lower=if(n) k/n else NA,upper=if(n) (k+unknown)/n else NA)
}
review <- d
i <- match("E10",d$case_id)
stopifnot(!is.na(i),d$due[i]==1,d$completed[i]==0)
review$completed[i] <- NA
out <- rbind(original=summarize(d),review=summarize(review))
print(out)
stopifnot(out[1,"among_known"]==.9,out[2,"among_known"]==1,all(out[,"complete"]==9))
# مقایسه با برنامهٔ پایتون روی یک کپی موقت
check_python <- function() {
  path <- tempfile(fileext=".csv")
  on.exit(unlink(path))
  write.csv(review,path,na="",quote=FALSE,row.names=FALSE)
  for(j in seq_len(nrow(out))) {
    f <- c(file,path)[j]
    result <- system2("python3",c("16_capstone_project/workshop/summarize.py",shQuote(f)),stdout=TRUE)
    stopifnot(is.null(attr(result,"status")))
    y <- out[j,]
    expected <- sprintf("records=%d due=%d known=%d completed=%d unknown=%d rate=%.1f%% bounds=%.1f%%..%.1f%%",
      nrow(d), y["due"], y["due"]-y["unknown"],y["complete"],y["unknown"],
      100*y["among_known"],100*y["lower"],100*y["upper"])
    stopifnot(identical(result,expected))
    print(result)
  }
}
check_python()
cat("M08-L03\n")
alpha <- .05
print(c(independent=1-(1-alpha)^20,identical=alpha,bonferroni=alpha/20))
est <- 1.2
se <- (2.2-.2)/(2*qnorm(.975))
print(c(se=se,lower=est-qnorm(.975)*se,upper=est+qnorm(.975)*se,
        p=2*pnorm(-abs(est/se)),important=3))
risks <- c(36/60,18/40)
print(c(A=risks[1],B=risks[2],difference=risks[1]-risks[2]))
print(c(by84=86<=84,by90=86<=90))
# نسبت خطر فرضی درس با فاصلهٔ گرد شده
rr <- .78
print(c(relative_change=rr-1,lower=.58-1,upper=1.04-1))
baseline <- c(.1,.4)
print(data.frame(baseline,comparison=baseline*rr,difference=baseline*(rr-1)))
