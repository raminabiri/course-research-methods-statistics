import numpy as np
from scipy.stats import norm
n=np.array([200,180,160,140]); a=np.array([20,24,30,35]); x=np.array([10.,20.,30.]); y=np.log((a[1:]/n[1:])/(a[0]/n[0])); v=1/a-1/n
S=np.diag(v[1:])+v[0]*np.ones((3,3))
np.linalg.cholesky(S)
for label,M in [('shared',S),('independence',np.diag(np.diag(S)))]:
 z=np.linalg.solve(M,x); se=np.sqrt(1/(x@z)); b=z@y/(x@z)
 print(label,'beta',b,'SE',se,'RR10 CI',np.exp(10*np.array([b,b-1.96*se,b+1.96*se])))
print('y',y,'\nS',S)
assert np.allclose(S[np.triu_indices(3,1)],.045)
