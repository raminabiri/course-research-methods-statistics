# شکل ساختگی برای درس آزمون تشخیصی
set.seed(2026)
source("03_study_designs/code/lesson_checks.R")
curve_data <- screen(10000,seq(.01,.2,.001),.9,.9)
png("03_study_designs/assets/figures/predictive.png",1200,660,res=140)
par(mar=c(4.5,5,1.5,1),las=1)
plot(100*curve_data$p,100*curve_data$ppv,type="l",lwd=3,col="#006856",
     xlab="Prevalence (%)",ylab="",xaxt="n",xlim=c(0,21),ylim=c(0,80),bty="n")
axis(1,at=c(0,1,2,5,10,15,20))
mtext("PPV (%)",2,3,las=0)
points(100*x$p,100*x$ppv,pch=19,col="#aa4819",cex=1.2)
text(100*x$p,100*x$ppv,sprintf("%.1f%%",100*x$ppv),pos=c(1,1,1,3),col="#7e3618")
invisible(dev.off())
