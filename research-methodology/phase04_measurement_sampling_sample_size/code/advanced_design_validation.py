"""Normal approximations for teaching; not exact trial design."""
from math import ceil, sqrt, isfinite
from scipy.stats import norm

def positive(x):
    if not isfinite(x) or x <= 0:
        raise ValueError("positive finite value required")
    return x

def probability(x):
    if not 0 < x < 1:
        raise ValueError("probability must be in (0,1)")
    return x

def quantiles(alpha, power, two_sided=True):
    probability(alpha); probability(power)
    if power <= .5 or alpha >= .5:
        raise ValueError("require power > .5 and alpha < .5")
    return norm.ppf(1-alpha/(2 if two_sided else 1))+norm.ppf(power)

def two_proportions(p,q,alpha=.05,power=.8):
    probability(p); probability(q)
    positive(abs(p-q))
    quantiles(alpha,power)
    m=(p+q)/2
    return ceil((norm.ppf(1-alpha/2)*sqrt(2*m*(1-m))+norm.ppf(power)*sqrt(p*(1-p)+q*(1-q)))**2/(p-q)**2)

def case_control(p0,odds_ratio,alpha=.05,power=.8):
    probability(p0); positive(odds_ratio)
    p1=odds_ratio*p0/(1-p0+odds_ratio*p0)
    return two_proportions(p0,p1,alpha,power)

def noninferiority(sd,margin,delta=0,alpha=.025,power=.8):
    positive(sd); positive(margin); positive(margin+delta)
    return ceil(2*sd**2*quantiles(alpha,power,False)**2/(margin+delta)**2)

def equivalence_centered(sd,margin,alpha=.05,power=.9):
    positive(sd); positive(margin); quantiles(alpha,power,False)
    return ceil(2*sd**2*(norm.ppf(1-alpha)+norm.ppf((1+power)/2))**2/margin**2)

def paired(sd_difference,delta,alpha=.05,power=.8):
    return ceil(positive(sd_difference)**2*quantiles(alpha,power)**2/positive(abs(delta))**2)

def design_effect(m,icc):
    if not isinstance(m,int) or m<1 or not 0<=icc<=1:
        raise ValueError("invalid cluster size or ICC")
    return 1+(m-1)*icc

def tests():
    assert two_proportions(.3,.15)==121
    assert case_control(.2,2)==172
    assert two_proportions(.1,.2)==199
    assert noninferiority(10,4)==99
    assert equivalence_centered(10,4)==136
    assert paired(8,3)==56
    assert abs(design_effect(40,.05)-2.95)<1e-12
    assert design_effect(1,.9)==1
    for fn,args in [(noninferiority,(10,4,-4)),(two_proportions,(.2,.2)),(design_effect,(0,.1)),(paired,(8,0))]:
        try: fn(*args)
        except ValueError: continue
        raise AssertionError("invalid input accepted")
    print("12 checks passed")

if __name__=="__main__":
    tests()
