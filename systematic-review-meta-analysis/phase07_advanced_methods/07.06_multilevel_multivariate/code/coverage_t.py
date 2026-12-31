import numpy as np
from scipy.stats import t
rng=np.random.default_rng(7064)
mu0=np.array([-.3,.15]); T0=np.array([[.06,.025],[.025,.04]])
V=np.array([[.04,.01],[.01,.05]])
# Equal V, complete pairs: exact constrained REML
L=np.linalg.cholesky(V)
for k in [10,30,80]:
 estimates=[]; covers=[]; boundary=[]; tc=[]
 for _ in range(2000):
  y=rng.multivariate_normal(mu0,V+T0,k); mu=y.mean(0)
  z=np.linalg.solve(L,(y-mu).T).T
  d,U=np.linalg.eigh(z.T@z/(k-1)); T=L@U@np.diag(np.maximum(d-1,0))@U.T@L.T
  se=np.sqrt(np.diag(V+T)/k)
  estimates.append(mu); covers.append(abs(mu-mu0)<=1.96*se); boundary.append(min(d)<=1); tc.append(abs(mu-mu0)<=t.ppf(.975,k-1)*y.std(0,ddof=1)/np.sqrt(k))
 print(k,'bias',np.mean(estimates,0)-mu0,'coverage',np.mean(covers,0),'boundary',np.mean(boundary),'ordinary t',np.mean(tc,0))
