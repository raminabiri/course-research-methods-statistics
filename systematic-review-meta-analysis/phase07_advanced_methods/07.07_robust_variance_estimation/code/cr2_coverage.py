import numpy as np
from scipy.stats import t
rng=np.random.default_rng(7073)
R=10000
for k in (6,12,30):
 n=np.resize([2,3,4,5,6,8],k); N=n.sum(); h=n/N
 Q=np.eye(k)-np.ones((k,1))@h[None,:]
 D=np.diag(n*n/(1-h)/N**2)
 M=np.diag(1/np.sqrt(n))@Q.T@D@Q@np.diag(1/np.sqrt(n))
 df=np.trace(M)**2/np.trace(M@M)
 for tau in (0,.03):
  y=rng.normal(size=(R,k))*np.sqrt(tau+.04/n); b=y@h; g=(y-b[:,None])*n
  v0=(g*g).sum(1)/N**2; v1=v0*k/(k-1); v2=(g*g/(1-h)).sum(1)/N**2
  cover=[np.mean(abs(b)<=c*np.sqrt(v)) for c,v in [(1.96,v0),(t.ppf(.975,k-1),v1),(t.ppf(.975,df),v2)]]
  print(k,tau,round(df,4),np.round(cover,4), 'bias',round(b.mean(),6))
