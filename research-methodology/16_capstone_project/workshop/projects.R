read_project <- function(file, fields) {
  x <- read.csv(file)
  stopifnot(identical(names(x), fields), nrow(x)>0,
            !anyNA(x), !anyDuplicated(x$id), all(nzchar(trimws(x$id))),
            all(x$group %in% c("A","B")), sum(x$group=="A")>=2,
            sum(x$group=="B")>=2)
  x$group <- factor(x$group, levels=c("A","B"))
  x
}
d <- read_project("groups.csv",c("id","group","score"))
stopifnot(is.numeric(d$score), all(is.finite(d$score)))
print(aggregate(score ~ group,d,function(x) c(n=length(x),mean=mean(x),sd=sd(x))))
w <- t.test(score ~ group, data=d)
print(round(c(A_minus_B=unname(w$estimate[1]-w$estimate[2]),
              lower=w$conf.int[1],upper=w$conf.int[2]),3))

library(survival)
s <- read_project("cohort.csv",c("id","group","days","event"))
stopifnot(is.numeric(s$days),all(is.finite(s$days)),all(s$days>0),
          all(s$event %in% 0:1), all(tapply(s$event,s$group,sum)>0))
print(table(s$group,s$event))
f <- Surv(days,event) ~ group
km <- survfit(f,data=s)
print(summary(km,times=30))
pdf("cohort_plot.pdf",width=7,height=5)
plot(km,col=c("#155766","#AE4721"),lty=1:2,lwd=2,mark.time=TRUE,
     xlab="Days since enrollment",ylab="Probability of no return yet")
legend("topright",legend=c("A","B"),col=c("#155766","#AE4721"),lty=1:2,lwd=2,bty="n")
dev.off()
print(survdiff(f,data=s))
fit <- coxph(f,data=s)
print(round(exp(cbind(HR=coef(fit),confint(fit))),3))
print(cox.zph(fit))
