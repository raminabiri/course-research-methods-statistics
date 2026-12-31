import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(7061)
blocks=[]
for i in range(60):
 m=1+i%4; s=np.linspace(.12,.25,m)*(1+i/120); V=.3*np.outer(s,s)+.7*np.diag(s*s); J=np.ones((m,m)); I=np.eye(m)
 y=rng.multivariate_normal(np.full(m,-.3),V+.06*J+.025*I); blocks.append((y,V,J,I))
def fit(t):
 A=B=ld=0.; terms=[]
 for y,V,J,I in blocks:
  M=V+t[0]*J+t[1]*I; W=np.linalg.inv(M); q=np.ones(len(y)); A+=q@W@q; B+=q@W@y; ld+=np.linalg.slogdet(M)[1]; terms.append((y,W))
 mu=B/A; Q=sum((y-mu)@W@(y-mu) for y,W in terms)
 return ld+np.log(A)+Q,mu,A**-.5
runs=[minimize(lambda t:fit(t)[0],s,bounds=[(0,None)]*2,method='L-BFGS-B') for s in ([0,0],[.05,.05],[.2,.1])]
assert all(r.success for r in runs)
assert np.ptp([r.fun for r in runs])<1e-6
print('studies',len(blocks),'effects',sum(len(b[0]) for b in blocks))
for r in runs: print(r.x,fit(r.x))
