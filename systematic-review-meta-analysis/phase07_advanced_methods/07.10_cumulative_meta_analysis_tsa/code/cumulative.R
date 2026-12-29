library(metafor)
d <- read.csv("data/cumulative_synthetic.csv")
d <- d[order(d$year,d$study),]
d <- escalc(measure="RR",ai=eT,bi=nT-eT,ci=eC,di=nC-eC,data=d)
out <- do.call(rbind,lapply(seq_len(nrow(d)),function(k){
 z <- d[seq_len(k),]
 a <- rma(yi,vi,data=z,method="FE")
 b <- if(k>1) rma(yi,vi,data=z,method="REML") else a
 data.frame(k=k,year=z$year[k],RR_FE=exp(coef(a)),lo_FE=exp(a$ci.lb),hi_FE=exp(a$ci.ub),RR_RE=exp(coef(b)),lo_RE=exp(b$ci.lb),hi_RE=exp(b$ci.ub),tau2=if(k>1)b$tau2 else NA,Z_FE=as.numeric(coef(a))/a$se)
}))
dir.create("outputs",showWarnings=FALSE)
write.csv(out,"outputs/cumulative.csv",row.names=FALSE)
pdf("outputs/cumulative.pdf")
plot(out$RR_RE,out$k,xlim=range(c(out$lo_RE,out$hi_RE,1)),ylim=rev(range(out$k)),xlab="RR",ylab="Cumulative studies",log="x")
segments(out$lo_RE,out$k,out$hi_RE,out$k)
abline(v=1,lty=2)
dev.off()
print(out)
print(sessionInfo())
