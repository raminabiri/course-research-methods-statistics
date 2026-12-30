import csv
import numpy as np
from scipy.stats import chi2, norm
with open('data/network_synthetic.csv') as f:
    rows=list(csv.DictReader(f))
assert len({r['study'] for r in rows})==len(rows)
node={'A':np.zeros(2),'B':np.array([1.,0.]),'C':np.array([0.,1.])}
X=[]; y=[]; v=[]
for r in rows:
    e,n,f,m=[int(r[k]) for k in ('e1','n1','e2','n2')]
    assert 0<e<n and 0<f<m
    X.append(node[r['t1']]-node[r['t2']]); y.append(np.log((e/n)/(f/m))); v.append(1/e-1/n+1/f-1/m)
X,y,v=map(np.array,(X,y,v))
def fit(X,y,v):
    assert np.linalg.matrix_rank(X)==2
    C=np.linalg.inv(X.T@(X/v[:,None])); b=C@X.T@(y/v)
    return b,C
b,C=fit(X,y,v)
for a,z in [('B','A'),('C','A'),('B','C')]:
    l=node[a]-node[z]; d=l@b; s=np.sqrt(l@C@l)
    print(a,z,*np.exp([d,d-1.96*s,d+1.96*s]))
Q=np.sum((y-X@b)**2/v); print('Q',Q,chi2.sf(Q,len(y)-2))
for a in node:
    scores=[]
    for z in node:
        if a!=z:
            l=node[a]-node[z]; scores.append(norm.cdf(-(l@b)/np.sqrt(l@C@l)))
    print('P-score',a,np.mean(scores))
for i,r in enumerate(rows):
    keep=np.arange(len(rows))!=i; bb,cc=fit(X[keep],y[keep],v[keep]); print('omit',r['study'],np.exp(bb[0]))
assert np.allclose(b,[-.42545702,-.22103783],atol=1e-7)
