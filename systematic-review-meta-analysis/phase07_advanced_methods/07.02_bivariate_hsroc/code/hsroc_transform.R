# Run from module directory. Equivalent HSROC parameterization of fitted binomial model.
source("code/bivariate.R")
mu <- fixef(fit)[c("se","sp")]
S <- as.matrix(VarCorr(fit)$study)[c("se","sp"),c("se","sp")]
stopifnot(all(diag(S)>0))
beta <- log(sqrt(S[2,2]/S[1,1]))
theta <- (exp(beta/2)*mu[1]-exp(-beta/2)*mu[2])/2
alpha <- exp(beta/2)*mu[1]+exp(-beta/2)*mu[2]
print(c(theta=theta,alpha=alpha,beta=beta))
A <- rbind(c(exp(beta/2)/2,-exp(-beta/2)/2),c(exp(beta/2),exp(-beta/2)))
print(A %*% S %*% t(A))
fpr <- seq(.001,.999,length.out=500)
tpr <- plogis(exp(-beta)*qlogis(fpr)+alpha*exp(-beta/2))
dir.create("outputs",showWarnings=FALSE)
pdf("outputs/hsroc.pdf")
plot(fpr,tpr,type="l",xlim=c(0,1),ylim=c(0,1),xlab="FPR",ylab="TPR")
points(d$FP/(d$FP+d$TN),d$TP/(d$TP+d$FN))
dev.off()
# Equivalent reparameterization, not independent HSROC fit. Boundary fits unreliable.
