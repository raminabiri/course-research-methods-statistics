import numpy as np
from scipy.optimize import minimize
rng=np.random.default_rng(7063)
k=80
T0=np.array([[.06,.025],[.025,.04]])
V=np.array([np.diag(s*s)+.25*np.array([[0,s.prod()],[s.prod(),0]]) for s in rng.uniform(.12,.30,(k,2))])
y=np.array([rng.multivariate_normal([-.3,.15],v+T0) for v in V])
mask=rng.random(k)>.35

def fit(p,mode):
 a,b,c=p; L=np.array([[a,0],[b,c]]); T=L@L.T
 A=np.zeros((2,2)); B=np.zeros(2); ld=0.; blocks=[]
 for i in range(k):
  if mode=='complete' and not mask[i]: continue
  H=np.eye(2) if mask[i] or mode=='full' else np.eye(2)[:1]
  z=H@y[i]; M=H@(V[i]+T)@H.T; W=np.linalg.inv(M)
  A+=H.T@W@H; B+=H.T@W@z; ld+=np.linalg.slogdet(M)[1]; blocks.append((z,H,W))
 C=np.linalg.inv(A); mu=C@B
 Q=sum((z-H@mu)@W@(z-H@mu) for z,H,W in blocks)
 return ld+np.linalg.slogdet(A)[1]+Q,mu,C,T
print('studies',k,'paired',mask.sum())
for mode in ['full','observed','complete']:
 runs=[minimize(lambda p:fit(p,mode)[0],s,bounds=[(0,None),(None,None),(0,None)],method='L-BFGS-B') for s in ([.1,0,.1],[.3,.1,.3],[.5,-.1,.5])]
 assert all(r.success for r in runs)
 assert np.ptp([r.fun for r in runs])<1e-5
 obj,mu,C,T=fit(min(runs,key=lambda r:r.fun).x,mode)
 assert np.linalg.eigvalsh(T).min()>-1e-10
 print(mode,'mu',mu,'SE',np.sqrt(C.diagonal()),'T',T.tolist(),'objective',obj)
