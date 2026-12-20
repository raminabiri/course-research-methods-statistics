# بازسازی تمرین‌های ساختگی از ریشهٔ دوره
cat("M11-L01 and M11-L02\n")
d <- read.csv("data/survey_data.csv")
stopifnot(!anyDuplicated(d$id))
fit <- lm(post_score ~ group + pre_score,data=d,na.action=na.omit)
complete <- complete.cases(d[c("post_score","group","pre_score")])
print(table(d$group,complete))
print(colSums(is.na(d[c("post_score","group","pre_score")])))
print(c(total=nrow(d),included=nobs(fit),excluded=sum(!complete),rank=fit$rank,df=df.residual(fit)))
print(coef(summary(fit))["groupintervention",])
print(confint(fit)["groupintervention",])
stopifnot(nobs(fit)==sum(complete),df.residual(fit)==385,nobs(fit)-fit$rank==385)
print(c(checklist_gap=100-94,female=102/201,hypothetical=201-20,relative=(10-7)/10,
        absolute=(10-7)/100,raw_difference=36/60-18/40,raw_ratio=(36/60)/(18/40),
        offer_difference=(36-29)/50))
cat("M11-L06\n")
index <- function(x) {
  ranked <- sort(x,decreasing=TRUE)
  c(citations=sum(x),h=sum(ranked>=seq_along(ranked)))
}
print(rbind(A=index(c(40,20,7,3,1)),B=index(rep(8,5))))
