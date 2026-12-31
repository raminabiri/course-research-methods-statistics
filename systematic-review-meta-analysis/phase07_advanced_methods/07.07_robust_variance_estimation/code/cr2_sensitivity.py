import numpy as np
from scipy.stats import t
rng=np.random.default_rng(7072)
sizes=[2,3,4,5,6,8,3,5]
X=[]; Y=[]; S=[]
for i,n in enumerate(sizes):
 x=np.column_stack((np.ones(n),np.full(n,i%2)))
 s=np.linspace(.15,.35,n); phi=.4*np.outer(s,s)+.6*np.diag(s*s)
 y=x@[-.3,.2]+rng.multivariate_normal(np.zeros(n),phi+.03*np.ones((n,n)))
 X.append(x); Y.append(y); S.append(s)
def fit(rho,omit=None):
 Z=[]; U=[]
 for i,(x,y,s) in enumerate(zip(X,Y,S)):
  if i==omit: continue
  L=np.linalg.cholesky(rho*np.outer(s,s)+(1-rho)*np.diag(s*s)); Z.append(np.linalg.solve(L,x)); U.append(np.linalg.solve(L,y))
 z=np.vstack(Z); u=np.concatenate(U); B=np.linalg.inv(z.T@z); beta=B@z.T@u; P=np.eye(len(u))-z@B@z.T; e=P@u
 Q=np.zeros_like(P); j=0
 for zi in Z:
  n=len(zi); sl=slice(j,j+n); d,v=np.linalg.eigh(P[sl,sl]); assert min(d)>1e-10
  A=(v*d**-.5)@v.T; q=P[:,sl]@A@zi@B[:,1]; Q+=np.outer(q,q); j+=n
 assert np.isclose(np.trace(Q),B[1,1]); se=np.sqrt(u@Q@u); df=np.trace(Q)**2/np.trace(Q@Q); ci=beta[1]+t.ppf([.025,.975],df)*se
 return np.r_[beta,se,df,ci]
print('rho omit intercept moderator SE df lower upper')
for rho in [0,.2,.4,.6,.8,.95]: print(rho,'none',*np.round(fit(rho),6))
for i in range(8): print(.4,i+1,*np.round(fit(.4,i),6))
