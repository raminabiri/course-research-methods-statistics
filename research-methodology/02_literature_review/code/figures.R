dat <- read.csv("data/meta_studies.csv")

## ---- ۱) اندازه اثر هر مطالعه
sp  <- sqrt(((dat$n1 - 1) * dat$sd1^2 + (dat$n2 - 1) * dat$sd2^2) / (dat$n1 + dat$n2 - 2))
d   <- (dat$mean1 - dat$mean2) / sp
J   <- 1 - 3 / (4 * (dat$n1 + dat$n2) - 9)            # اصلاح سوگیری نمونه کوچک
dat$g  <- J * d
dat$vg <- J^2 * ((dat$n1 + dat$n2) / (dat$n1 * dat$n2) + d^2 / (2 * (dat$n1 + dat$n2)))

## ---- ۲) مدل اثر ثابت (وزن معکوس واریانس)
w      <- 1 / dat$vg
g_fe   <- sum(w * dat$g) / sum(w)
se_fe  <- sqrt(1 / sum(w))

## ---- ۳) ناهمگونی و مدل اثرات تصادفی (DerSimonian–Laird)
k    <- nrow(dat)
Q    <- sum(w * (dat$g - g_fe)^2)
tau2 <- max(0, (Q - (k - 1)) / (sum(w) - sum(w^2) / sum(w)))
I2   <- max(0, (Q - (k - 1)) / Q) * 100
wr    <- 1 / (dat$vg + tau2)
g_re  <- sum(wr * dat$g) / sum(wr)
se_re <- sqrt(1 / sum(wr))
pi_lo <- g_re - qt(.975, k - 2) * sqrt(tau2 + se_re^2)  # فاصله پیش‌بینی
pi_hi <- g_re + qt(.975, k - 2) * sqrt(tau2 + se_re^2)
set.seed(42)
library(metafor)
fit <- rma(yi=dat$g,vi=dat$vg,method="DL")
for(type in c("forest","funnel")){
 png(paste0("02_literature_review/assets/figures/",type,".png"),900,600)
 if(type=="forest") forest(fit,slab=dat$study) else funnel(fit)
 dev.off()
}
print(data.frame(dat$study,g=dat$g,v=dat$vg,w,wr))
fixed <- rma(yi=dat$g,vi=dat$vg,method="FE")
pred <- predict(fit,pi.type="Riley")
manual <- c(FE=g_fe,DL=g_re,Q=Q,I2=I2,tau2=tau2,lower=pi_lo,upper=pi_hi)
package <- c(fixed$b,fit$b,fit$QE,fit$I2,fit$tau2,pred$pi.lb,pred$pi.ub)
print(cbind(manual,package))
print(c(k=k,W=sum(w),S=sum(w*dat$g),C=sum(w)-sum(w^2)/sum(w),WR=sum(wr),SR=sum(wr*dat$g),se=se_re,t=qt(.975,k-2)))
stopifnot(max(abs(manual-package))<1e-8)
# Recompute the effect and variance directly from the reported summaries.
es <- escalc("SMD",m1i=mean1,sd1i=sd1,n1i=n1,m2i=mean2,sd2i=sd2,n2i=n2,data=dat)
raw_fit <- rma(yi,vi,data=es,method="DL")
print(data.frame(study=dat$study,manual_g=dat$g,escalc_g=es$yi,manual_v=dat$vg,escalc_v=es$vi))
print(c(DL=as.numeric(raw_fit$b),Q=raw_fit$QE,I2=raw_fit$I2,tau2=raw_fit$tau2))
