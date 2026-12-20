# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M10-L01\n")
print(c(messages=48/60,people=40/50))
cat("M10-L03\n")
costs <- c(coordination=4*120,tests=80*15,travel=12*10)
print(costs)
print(c(total=sum(costs),recruit_months=ceiling(120/20),followup_days=12*7))
stopifnot(sum(costs)==1800)
