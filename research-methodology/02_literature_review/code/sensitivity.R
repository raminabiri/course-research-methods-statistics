# داده‌های ساختگی درس نقد شواهد
set.seed(2026)
source("02_literature_review/code/lesson_checks.R")
png("02_literature_review/assets/figures/missing_outcomes.png",1200,680,res=140)
par(mar=c(5,5,1.5,1),las=1)
plot(NA,xlim=c(0,15),ylim=c(-8,31),xlab="Additional completions in offer group",
     ylab="",bty="n",xaxt="n")
axis(1,at=0:15)
mtext("Difference (percentage points)",side=2,line=3,las=0)
abline(h=0,lty=2,col="grey40")
cols <- c("#006856","#934e00","#4254ac")
for(j in 0:2) {
  z <- cases[cases$usual==j,]
  lines(z$offer,z$diff*100,type="b",col=cols[j+1],pch=16+j,lwd=2)
}
legend("topleft",title="Additional completions in usual care",legend=0:2,
       col=cols,pch=16:18,lty=1,bty="n")
invisible(dev.off())
