import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(705)
x=np.array([10.,20.,30.,40.]); X=np.column_stack([x,(x**3-2*np.maximum(x-20,0)**3)/1600])/10
z=[]; V=[]
for i in range(40):
 S=(.03*np.eye(4)+.01)*(.5+i/40)
 A=np.linalg.inv(X.T@np.linalg.solve(S,X)); V.append(A)
 b=rng.multivariate_normal([.2,-.3],[[.04,-.015],[-.015,.06]])
 y=X@b+rng.multivariate_normal(np.zeros(4),S)
 z.append(A@X.T@np.linalg.solve(S,y))
z,V=np.array(z),np.array(V)
def fit(p):
 a,b,c=p; L=np.array([[a,0],[b,c]]); T=L@L.T
 M=V+T; W=np.linalg.inv(M); C=np.linalg.inv(W.sum(0)); mu=C@np.einsum('ijk,ik->j',W,z); d=z-mu
 obj=np.linalg.slogdet(M)[1].sum()-np.linalg.slogdet(C)[1]+np.einsum('ij,ijk,ik->',d,W,d)
 return obj,mu,C,T
runs=[minimize(lambda p:fit(p)[0],p,method='L-BFGS-B',bounds=[(0,None),(None,None),(0,None)]) for p in [[.1,0,.1],[.3,-.1,.3],[.5,.1,.5]]]
assert all(r.success for r in runs)
r=min(runs,key=lambda r:r.fun); obj,mu,C,T=fit(r.x)
assert np.ptp([r.fun for r in runs])<1e-6
assert np.linalg.eigvalsh(T).min()>=-1e-10
print('objectives', [r.fun for r in runs]); print('mu',mu); print('T',T)
for d,c in zip(x,X):
 m=c@mu;s=np.sqrt(c@C@c);p=np.sqrt(c@(C+T)@c);print(d,np.exp([m,m-1.96*s,m+1.96*s,m-1.96*p,m+1.96*p]))
