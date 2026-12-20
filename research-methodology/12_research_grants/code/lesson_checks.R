# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M12-L01\n")
items <- c(staff=6*9,messages=600*.02,tests=80*.4,meetings=2*5)
total <- sum(items)
print(items)
revised <- total-5-600*(.02-.015)
print(c(total=total,higher_rate=total+600*.02*.25,remaining=120-total-600*.02*.25,
        shortfall=total-95,operating_cost=revised,request=revised-5))
cat("M12-L03\n")
monthly <- (15+10)*.6
print(c(monthly=monthly,planned=monthly*3,achievement=36/(monthly*3),
        unspent=54-48,forecast=48+70,overrun=48+70-total))
stopifnot(total==108,revised==100,monthly==15)
