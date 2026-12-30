import numpy as np
from scipy.optimize import minimize_scalar
import csv
from itertools import groupby
b=[];v=[]
with open('data/dose_synthetic.csv') as f:
    rows=sorted(csv.DictReader(f),key=lambda r:r['study'])
for k,g in groupby(rows,lambda r:r['study']):
    a=list(g)
    assert len(a)==2
    x=np.array([float(r['dose']) for r in a])
    y=np.array([float(r['logRR']) for r in a])
    S=np.diag([float(r['var']) for r in a])
    S[0,1]=S[1,0]=float(a[0]['cov'])
    np.linalg.cholesky(S)
    z=np.linalg.solve(S,x); vv=1/(x@z); bb=vv*(z@y)
    b.append(bb);v.append(vv);print(k,bb,vv)
b,v=np.array(b),np.array(v)
def fit(t):
    w=1/(v+t); m=w@b/w.sum(); q=w@((b-m)**2)
    return np.log(v+t).sum()+np.log(w.sum())+q,m,1/np.sqrt(w.sum()),q
for t in [0,.0001,.001]:
    o,m,s,q=fit(t);print(t,m,s,np.exp(10*np.array([m,m-1.96*s,m+1.96*s])),q)
o=minimize_scalar(lambda t:fit(t)[0],bounds=(0,.1),method='bounded',options={'xatol':1e-14})
assert o.success
t=min([0.,o.x,.1],key=lambda t:fit(t)[0])
print('REML tau2',t,fit(t))
