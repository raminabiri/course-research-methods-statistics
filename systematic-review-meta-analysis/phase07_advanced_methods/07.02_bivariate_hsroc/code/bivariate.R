# Run from module directory. Requires lme4.
library(lme4)
d <- read.csv("../07.01_diagnostic_test_accuracy/data/dta_synthetic.csv")
stopifnot(all(d$TP+d$FN>0),all(d$TN+d$FP>0))
z <- rbind(data.frame(study=d$study_id,se=1,sp=0,y=d$TP,f=d$FN),
           data.frame(study=d$study_id,se=0,sp=1,y=d$TN,f=d$FP))
fit <- glmer(cbind(y,f)~0+se+sp+(0+se+sp|study),data=z,family=binomial,nAGQ=1)
print(summary(fit))
print(plogis(fixef(fit)))
print(VarCorr(fit))
print(isSingular(fit))
print(fit@optinfo$conv)
print(sessionInfo())
