import numpy as np
from scipy.linalg import block_diag
from scipy.stats import chi2
def basis(x):
    x=np.asarray(x,dtype=float)
    a,b,c=0.,20.,40.
    h=(np.maximum(x-a,0)**3-(c-a)/(c-b)*np.maximum(x-b,0)**3+(b-a)/(c-b)*np.maximum(x-c,0)**3)/(c-a)**2
    return np.column_stack((x,h))
dose=np.array([10.,20.,30.,40.])
X0=basis(dose)-basis([0.])
S0=np.full((4,4),.01)
np.fill_diagonal(S0,.04)
X=np.tile(X0,(4,1))
S=block_diag(*([S0]*4))
truth=np.array([.02,-.03])
y=X@truth
V=np.linalg.inv(X.T@np.linalg.solve(S,X))
beta=V@X.T@np.linalg.solve(S,y)
assert np.allclose(beta,truth)
print("Synthetic common-effect coefficients:",beta)
print("Nonlinearity Wald p:",chi2.sf(beta[1]**2/V[1,1],1))
for x in range(0,41,5):
    c=(basis([x])-basis([0.]))[0]
    m=c@beta
    se=np.sqrt(c@V@c)
    print(x,*np.exp([m,m-1.96*se,m+1.96*se]))
