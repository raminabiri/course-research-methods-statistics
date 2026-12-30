import csv
import numpy as np
from scipy.optimize import minimize_scalar
from scipy.stats import chi2
with open('data/network_synthetic.csv') as f:
    rows=list(csv.DictReader(f))
node={'A':np.zeros(2),'B':np.array([1.,0.]),'C':np.array([0.,1.])}
X=[]; y=[]; v=[]; groups=[]
for r in rows:
    e,n,f,m=[int(r[k]) for k in ('e1','n1','e2','n2')]
    assert 0<e<n and 0<f<m
    X.append(node[r['t1']]-node[r['t2']]); y.append(np.log((e/n)/(f/m))); v.append(1/e-1/n+1/f-1/m); groups.append(r['t1']+r['t2'])
X,y,v,groups=map(np.array,(X,y,v,groups))
assert len(set(r['study'] for r in rows))==len(rows)
def fit(t):
    w=1/(v+t); A=X.T@(w[:,None]*X); C=np.linalg.inv(A); b=C@X.T@(w*y); Q=np.sum(w*(y-X@b)**2)
    return np.log(v+t).sum()+np.linalg.slogdet(A)[1]+Q,b,Q
opt=minimize_scalar(lambda t:fit(t)[0],bounds=(0,2),method='bounded')
assert opt.success
candidates=[0.,opt.x,2.]; t=min(candidates,key=lambda t:fit(t)[0]); print('tau2',t,'objective',fit(t)[0])
means={}; variances={}; within=0.
for g in ('BA','CA','BC'):
    k=groups==g; w=1/v[k]; means[g]=np.average(y[k],weights=w); variances[g]=1/w.sum(); within+=np.sum(w*(y[k]-means[g])**2)
IF=means['BC']-means['BA']+means['CA']; se=np.sqrt(sum(variances.values())); qi=(IF/se)**2; total=fit(0)[2]
assert np.isclose(total,within+qi)
print('IF',IF,'SE',se,'p',chi2.sf(qi,1)); print('Q within',within,'Q inconsistency',qi,'Q total',total)
