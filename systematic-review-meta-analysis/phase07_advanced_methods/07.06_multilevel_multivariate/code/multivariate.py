import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(7062)
k=60
V=np.array([np.diag(s*s)+.25*np.array([[0,s[0]*s[1]],[s[0]*s[1],0]]) for s in rng.uniform(.12,.30,(k,2))])
T0=np.array([[.06,.025],[.025,.04]])
y=np.array([rng.multivariate_normal([-.3,.15],v+T0) for v in V])
def fit(p):
 a,b,c=p; L=np.array([[a,0],[b,c]]); T=L@L.T
 M=V+T; W=np.linalg.inv(M); C=np.linalg.inv(W.sum(0)); mu=C@np.einsum('ijk,ik->j',W,y); d=y-mu
 return np.linalg.slogdet(M)[1].sum()-np.linalg.slogdet(C)[1]+np.einsum('ij,ijk,ik->',d,W,d),mu,C,T
runs=[minimize(lambda p:fit(p)[0],s,bounds=[(0,None),(None,None),(0,None)],method='L-BFGS-B') for s in ([.1,0,.1],[.3,.1,.3],[.5,-.1,.5])]
assert all(r.success for r in runs)
assert np.ptp([r.fun for r in runs])<1e-6
r=min(runs,key=lambda r:r.fun); obj,mu,C,T=fit(r.x)
assert np.linalg.eigvalsh(T).min()>=-1e-10
print('objectives', [float(r.fun) for r in runs]); print('mu',mu); print('T',T); print('rho',T[0,1]/np.sqrt(T[0,0]*T[1,1])); print('RR CI',np.exp(np.column_stack([mu,mu-1.96*np.sqrt(C.diagonal()),mu+1.96*np.sqrt(C.diagonal())])))
