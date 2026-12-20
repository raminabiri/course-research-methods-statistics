# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M15-L02\n")
d <- read.csv("16_capstone_project/workshop/followup.csv")
due <- subset(d,due==1)
k <- sum(due$completed==1,na.rm=TRUE)
print(c(total=nrow(d),due=nrow(due),completed=k,original=k/nrow(due),alternative=k/11))
cat("M15-L04\n")
print(c(A=18/20,B=12/20,overall=(18+12)/40,missed_A=20-18,missed_B=20-12,
        offer=36/50,usual=29/50,absolute=(36-29)/50,relative=(36-29)/29))
stopifnot(k==9,nrow(due)==10)
