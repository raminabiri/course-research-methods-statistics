import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(706)
k=60; m=3
V=np.diag([.02,.04,.06])+.005*(np.ones((m,m))-np.eye(m))
J=np.ones((m,m)); I=np.eye(m)
y=rng.multivariate_normal(np.full(m,-.3),V+.06*J+.025*I,k)
def fit(t):
 M=V+t[0]*J+t[1]*I
 W=np.linalg.inv(M); one=np.ones(m); A=k*(one@W@one); b=np.sum(y@W@one)/A; d=y-b
 return k*np.linalg.slogdet(M)[1]+np.log(A)+np.einsum('ij,jl,il->',d,W,d),b,A**-.5
for start in [[0,0],[.05,.05],[.2,.1]]:
 r=minimize(lambda t:fit(t)[0],start,bounds=[(0,None)]*2,method='L-BFGS-B'); assert r.success
 print('tau3, tau2',r.x,'objective, mean, SE',fit(r.x))
assert np.linalg.eigvalsh(V).min()>0
