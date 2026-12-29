import csv
import numpy as np
from scipy.stats import norm
from scipy.optimize import minimize
with open("data/bias_synthetic.csv") as f:
    rows=list(csv.DictReader(f))
y=np.array([float(r["yi"]) for r in rows])
s=np.array([float(r["sei"]) for r in rows])
c=norm.ppf(.975)*s
sig=np.abs(y)>c
def nll(par,q):
    mu,tau=par
    sd=np.sqrt(s*s+tau*tau)
    ps=norm.cdf((-c-mu)/sd)+norm.sf((c-mu)/sd)
    den=ps+q*(1-ps)
    return -np.sum(norm.logpdf(y,mu,sd)+np.where(sig,0,np.log(q))-np.log(den))
for q in (1,.75,.5,.25,.1):
    fits=[minimize(nll,[np.mean(y),t],args=(q,),bounds=[(None,None),(0,None)],method="L-BFGS-B") for t in (0,.1,.5)]
    good=[f for f in fits if f.success and np.isfinite(f.fun)]
    if not good: raise RuntimeError(f"No convergence for q={q}")
    f=min(good,key=lambda f:f.fun)
    if q==1:
        assert np.isclose(f.fun,-np.sum(norm.logpdf(y,f.x[0],np.sqrt(s*s+f.x[1]**2))))
    print(q, f.x, np.exp(f.x[0]), f.fun)
