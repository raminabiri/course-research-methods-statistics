import numpy as np
from scipy.stats import t
rng=np.random.default_rng(7074)
R=20000
for k1 in [2,3,5,15]:
 k0=30-k1
 a=rng.normal(size=(R,k0)); b=rng.normal(size=(R,k1))
 delta=b.mean(1)-a.mean(1)
 v=a.var(1,ddof=1)/k0+b.var(1,ddof=1)/k1
 df=(1/k0+1/k1)**2/(1/(k0*k0*(k0-1))+1/(k1*k1*(k1-1)))
 v0=a.var(1)/k0+b.var(1)/k1
 print(k0,k1,round(df,6),round(np.mean(abs(delta)<=1.96*np.sqrt(v0)),5),round(np.mean(abs(delta)<=t.ppf(.975,df)*np.sqrt(v)),5))
