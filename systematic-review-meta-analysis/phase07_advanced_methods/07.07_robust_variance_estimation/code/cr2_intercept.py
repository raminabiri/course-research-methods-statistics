import numpy as np
from scipy.stats import t
# OLS working covariance I; unequal cluster sizes, intercept only
sizes=[2,3,4,5,6,8]
y=[np.linspace(a-.05,a+.05,n) for a,n in zip([-.1,-.4,.1,-.6,-.2,-.5],sizes)]
N=sum(sizes); k=len(sizes); beta=np.concatenate(y).mean()
g=np.array([(v-beta).sum() for v in y]); h=np.array(sizes)/N
cr0=g@g/N**2; cr1=cr0*k/(k-1); cr2=np.sum(g*g/(1-h))/N**2
# CR2 quadratic form under independent unit-variance working errors
X=np.ones((N,1)); P=np.eye(N)-X@X.T/N
Q=np.zeros((N,N)); j=0
for n in sizes:
 q=np.zeros(N); q[j:j+n]=1/(N*np.sqrt(1-n/N)); z=P@q; Q+=np.outer(z,z); j+=n
assert np.isclose(np.trace(Q),1/N)
assert np.isclose(np.concatenate(y)@Q@np.concatenate(y),cr2)
df=np.trace(Q)**2/np.trace(Q@Q)
print('N,k,beta',N,k,beta)
print('CR0,CR1,CR2',cr0,cr1,cr2)
print('df',df,'SE',np.sqrt(cr2),'CI',beta+t.ppf([.025,.975],df)*np.sqrt(cr2))
