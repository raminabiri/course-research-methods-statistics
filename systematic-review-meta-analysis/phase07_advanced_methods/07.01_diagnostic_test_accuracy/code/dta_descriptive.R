# Diagnostic Test Accuracy — 07.01. Run from module root.
# Base R only. Descriptive estimates, not pooled diagnostic meta-analysis.
args <- commandArgs(trailingOnly = TRUE)
input <- if (length(args) >= 1) args[1] else "data/dta_synthetic.csv"
out <- if (length(args) >= 2) args[2] else "outputs"
d <- read.csv(input, stringsAsFactors = FALSE)
cells <- c("TP","FN","FP","TN")
required <- c("study_id",cells,"threshold","setting")
stopifnot(nrow(d)>0, all(required %in% names(d)),
          !anyNA(d$study_id), all(nzchar(d$study_id)),
          !anyDuplicated(d$study_id))
for (nm in cells) {
  x <- d[[nm]]
  stopifnot(is.numeric(x), all(is.finite(x)), all(x>=0), all(x==floor(x)))
}
D <- d$TP+d$FN; H <- d$FP+d$TN
stopifnot(all(D>0),all(H>0))
wilson <- function(x,n,z=qnorm(.975)) {
  p <- x/n; den <- 1+z^2/n
  center <- (p+z^2/(2*n))/den
  half <- z*sqrt(p*(1-p)/n+z^2/(4*n^2))/den
  cbind(lo=pmax(0,center-half),hi=pmin(1,center+half))
}
div <- function(a,b) {
  ans <- a/b
  ans[b==0 & a==0] <- NA_real_
  ans
}
se <- d$TP/D; sp <- d$TN/H
seci <- wilson(d$TP,D); spci <- wilson(d$TN,H)
m <- data.frame(d, D=D,H=H,N=D+H,
                Se=se,Se_lo=seci[,1],Se_hi=seci[,2],
                Sp=sp,Sp_lo=spci[,1],Sp_hi=spci[,2],
                PPV=div(d$TP,d$TP+d$FP),NPV=div(d$TN,d$TN+d$FN),
                LRpos=div(se,1-sp),LRneg=div(1-se,sp),
                DOR=div(d$TP*d$TN,d$FP*d$FN),
                accuracy=(d$TP+d$TN)/(D+H))
# Asymptotic CI only if strictly positive cells; missing otherwise
positive <- apply(d[cells],1,function(x) all(x>0))
m$DOR_lo <- m$DOR_hi <- NA_real_
s <- sqrt(rowSums(1/as.matrix(d[positive,cells,drop=FALSE])))
m$DOR_lo[positive] <- exp(log(m$DOR[positive])-qnorm(.975)*s)
m$DOR_hi[positive] <- exp(log(m$DOR[positive])+qnorm(.975)*s)
dir.create(out,recursive=TRUE,showWarnings=FALSE)
write.csv(m,file.path(out,"study_metrics.csv"),row.names=FALSE,na="NA")
print(m[c("study_id","Se","Sp","LRpos","LRneg","DOR")],digits=5)
# Paired forest plot, identical order in both panels; no pooled diamond.
pdf(file.path(out,"paired_forest.pdf"),width=9,height=max(5,nrow(m)*.36+2))
par(mfrow=c(1,2),mar=c(4,5,3,1))
y <- rev(seq_len(nrow(m)))
panel <- function(est,lo,hi,title,labels=TRUE) {
  plot(est,y,xlim=c(0,1),ylim=c(.5,nrow(m)+.5),yaxt="n",xlab="Proportion",ylab="",main=title,pch=19)
  segments(lo,y,hi,y)
  points(est,y,pch=19)
  if(labels) axis(2,at=y,labels=m$study_id,las=1)
}
panel(m$Se,m$Se_lo,m$Se_hi,"Sensitivity (Wilson 95%)")
panel(m$Sp,m$Sp_lo,m$Sp_hi,"Specificity (Wilson 95%)")
dev.off()
pdf(file.path(out,"roc_scatter.pdf"),width=6,height=6)
plot(1-sp,se,xlim=c(0,1),ylim=c(0,1),asp=1,pch=19,
     xlab="False positive rate (1 - specificity)",ylab="Sensitivity",
     main="Study operating points (not fitted SROC)")
abline(0,1,lty=2,col="grey60")
text(1-sp,se,labels=m$study_id,pos=4,cex=.75,xpd=NA)
dev.off()
capture.output(sessionInfo(),file=file.path(out,"sessionInfo.txt"))
