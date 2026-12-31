import numpy as np
from scipy.linalg import block_diag
from scipy.stats import t
rng=np.random.default_rng(7072)
sizes=[2,3,4,5,6,8,3,5]
X=[]; Y=[]; Z=[]; U=[]
for i,n in enumerate(sizes):
 x=np.column_stack((np.ones(n),np.full(n,i%2)))
 s=np.linspace(.15,.35,n); phi=.4*np.outer(s,s)+.6*np.diag(s*s)
 y=x@[-.3,.2]+rng.multivariate_normal(np.zeros(n),phi+.03*np.ones((n,n)))
 L=np.linalg.cholesky(phi); X.append(x); Y.append(y); Z.append(np.linalg.solve(L,x)); U.append(np.linalg.solve(L,y))
z=np.vstack(Z); u=np.concatenate(U); B=np.linalg.inv(z.T@z); beta=B@z.T@u; P=np.eye(len(u))-z@B@z.T; e=P@u
meat=np.zeros((2,2)); Q=[np.zeros_like(P) for _ in range(2)]; j=0
for n,zi in zip(sizes,Z):
 sl=slice(j,j+n); d,v=np.linalg.eigh(P[sl,sl]); assert min(d)>1e-10
 A=(v*d**-.5)@v.T; g=zi.T@A@e[sl]; meat+=np.outer(g,g)
 for h in range(2):
  q=P[:,sl]@A@zi@B[:,h]; Q[h]+=np.outer(q,q)
 j+=n
C=B@meat@B; se=np.sqrt(np.diag(C)); df=np.array([np.trace(q)**2/np.trace(q@q) for q in Q]); assert np.allclose([np.trace(q) for q in Q],np.diag(B)); assert np.allclose([u@q@u for q in Q],np.diag(C))
print('N,k',len(u),len(sizes)); print('beta',beta); print('CR2',C); print('df',df); print('CI',np.column_stack((beta-t.ppf(.975,df)*se,beta+t.ppf(.975,df)*se))); print('assertions passed')
