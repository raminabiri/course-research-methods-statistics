import numpy as np
def covariance(se,rho):
    se=np.asarray(se,dtype=float)
    if se.ndim!=1 or len(se)<2 or not np.all(np.isfinite(se)) or np.any(se<=0):
        raise ValueError("Invalid SE")
    R=np.full((len(se),len(se)),rho,dtype=float)
    np.fill_diagonal(R,1.)
    V=R*np.outer(se,se)
    np.linalg.cholesky(V)
    return V
y=np.array([-.2,-.4])
for rho in (0.,.3,.5,.6,.9):
    V=covariance([.2,.3],rho)
    X=np.ones((2,1))
    B=np.linalg.inv(X.T@np.linalg.solve(V,X))
    beta=B@X.T@np.linalg.solve(V,y)
    print(rho, "GLS",beta[0],"SE",np.sqrt(B[0,0]),"equal-weight variance",V.sum()/4)
assert np.isclose(covariance([.2,.3],.5).sum()/4,.0475)
try:
    covariance([.2,.2,.2],-.6)
except np.linalg.LinAlgError:
    print("Invalid covariance rejected")
else:
    raise AssertionError("Invalid covariance accepted")
