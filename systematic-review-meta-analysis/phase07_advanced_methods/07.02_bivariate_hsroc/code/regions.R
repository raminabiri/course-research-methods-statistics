# Run from module directory after installing lme4.
source("code/bivariate.R")
mu <- fixef(fit)[c("se","sp")]
V <- as.matrix(vcov(fit))[c("se","sp"),c("se","sp")]
S <- as.matrix(VarCorr(fit)$study)[c("se","sp"),c("se","sp")]
ellipse <- function(M) {
  e <- eigen(M,symmetric=TRUE)
  stopifnot(min(e$values)> -1e-8)
  a <- seq(0,2*pi,length.out=361)
  xy <- sweep(sqrt(qchisq(.95,2))*e$vectors %*% diag(sqrt(pmax(e$values,0)),2) %*% rbind(cos(a),sin(a)),1,mu,"+")
  cbind(FPR=plogis(-xy[2,]),TPR=plogis(xy[1,]))
}
if(isSingular(fit)) warning("Boundary fit: regions may be unreliable")
dir.create("outputs",showWarnings=FALSE)
pdf("outputs/roc_regions.pdf")
plot(d$FP/(d$FP+d$TN),d$TP/(d$TP+d$FN),xlim=c(0,1),ylim=c(0,1),xlab="False positive rate",ylab="Sensitivity")
lines(ellipse(V),col="blue")
lines(ellipse(V+S),col="red",lty=2)
points(plogis(-mu[2]),plogis(mu[1]),pch=19)
legend("bottomright",c("Approximate confidence","Approximate prediction"),col=c("blue","red"),lty=c(1,2))
dev.off()
# Plug-in normal approximation; ignores uncertainty in S. Not exact coverage.
