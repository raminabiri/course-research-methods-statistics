# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M14-L01\n")
a <- 36/60
b <- 12/40
print(c(A=a,B=b,pooled=(36+12)/(60+40),equal=mean(c(a,b)),gap=a-(36+12)/(60+40)))
stopifnot(weighted.mean(c(a,b),c(60,40))==.48)
