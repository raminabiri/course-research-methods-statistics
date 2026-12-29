# Independent indirect comparison
a <- -.4; b <- -.1
se <- sqrt(.2^2+.15^2)
d <- a-b
print(c(RR=exp(d),lower=exp(d-1.96*se),upper=exp(d+1.96*se)))
X <- rbind(c(1,0),c(0,1),c(1,-1))
y <- c(a,b,-.25)
V <- diag(c(.2^2,.15^2,.18^2))
C <- solve(t(X)%*%solve(V,X))
print(C%*%t(X)%*%solve(V,y))

