# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M16-L01 and M16-L03\n")
d <- read.csv("16_capstone_project/workshop/followup.csv")
due <- subset(d,due==1)
k <- sum(due$completed==1,na.rm=TRUE)
print(c(rows=nrow(d),due=nrow(due),complete=k,baseline=k/nrow(due),
        difference=(36-29)/50))
stopifnot(nrow(due)==10,k==9)
# هر تغییر در نسخه‌ای جدا از دادهٔ اصلی
changed <- unknown <- due
changed$completed[match("E1",changed$case_id)] <- 0
unknown$completed[match("E10",unknown$case_id)] <- NA
summary_row <- function(x) {
  count <- sum(x$completed,na.rm=TRUE)
  missing <- sum(is.na(x$completed))
  c(complete=count,known=nrow(x)-missing,among_known=mean(x$completed,na.rm=TRUE),
    lower=count/nrow(x),upper=(count+missing)/nrow(x))
}
checks <- rbind(original=summary_row(due),changed=summary_row(changed),unknown=summary_row(unknown))
print(checks)
stopifnot(checks["changed","complete"]==8,checks["unknown","among_known"]==1,
          checks["unknown","lower"]==.9,checks["unknown","upper"]==1)
