# داده‌های ساختگی از تمرین‌های همین درس، بازه‌های متقارن با تقریب نرمال
z <- qnorm(.975)
effect <- c(-4,-8)
se <- rep(4/z,2)
w <- 1/se^2
mu <- weighted.mean(effect,w)
print(cbind(effect,lo=effect-z*se,hi=effect+z*se))
print(c(mu=mu,lo=mu-z/sqrt(sum(w)),hi=mu+z/sqrt(sum(w))))
week <- 12
effect <- c(14,4)
se <- c(7,3.5)
w <- 1/se^2
relative <- w/min(w)
print(cbind(effect,se,v=se^2,w,relative))
print(c(week=week,mean=mean(effect),numerator=sum(relative*effect),denominator=sum(relative),pooled=weighted.mean(effect,w)))
