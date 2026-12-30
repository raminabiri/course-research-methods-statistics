import numpy as np
from scipy.optimize import minimize
from scipy.stats import chi2
rng=np.random.default_rng(705)
x=np.array([10.,20.,30.,40.]); X=np.column_stack([x,(x**3-2*np.maximum(x-20,0)**3)/1600])/10
S=np.full((4,4),.01); np.fill_diagonal(S,.04)
V=np.linalg.inv(X.T@np.linalg.solve(S,X))
T=np.array([[.04,-.015],[-.015,.06]])
b=rng.multivariate_normal([.2,-.3],T,40)
y=b@X.T+rng.multivariate_normal(np.zeros(4),S,40)
z=y@np.linalg.solve(S,X)@V
# Equal within-study covariance: exact constrained REML via eigenvalue clipping
L=np.linalg.cholesky(V); W=np.linalg.solve(L,(z-z.mean(0)).T).T
D,U=np.linalg.eigh(W.T@W/(len(z)-1)); H=L@U@np.diag(np.maximum(D-1,0))@U.T@L.T
mu=z.mean(0); C=(V+H)/len(z)
assert np.linalg.eigvalsh(H).min()>-1e-10
print('mu',mu,'\nT',H,'\nV',V,'\nWald p',chi2.sf(mu[1]**2/C[1,1],1))
for d,c in zip(x,X):
 m=c@mu; se=np.sqrt(c@C@c); ps=np.sqrt(c@(C+H)@c); print(d,np.exp([m,m-1.96*se,m+1.96*se,m-1.96*ps,m+1.96*ps]))
