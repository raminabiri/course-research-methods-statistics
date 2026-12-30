from math import ceil, sqrt, log
from scipy.stats import norm, binom, t, nct

def prob(p):
    if not 0 < p < 1: raise ValueError('probability must be in (0,1)')
    return p

def positive(x):
    if not x > 0: raise ValueError('positive value required')
    return x

def prevalence(p,d,alpha=.05,N=None):
    raw=norm.ppf(1-prob(alpha)/2)**2*prob(p)*(1-p)/positive(d)**2
    return ceil(raw if N is None else raw/(1+(raw-1)/positive(N)))

def two_means(sd,delta,alpha=.05,power=.8):
    return ceil(2*positive(sd)**2*(norm.ppf(1-prob(alpha)/2)+norm.ppf(prob(power)))**2/positive(abs(delta))**2)

def t_power(n,d,alpha=.05):
    df=2*n-2; c=t.ppf(1-prob(alpha)/2,df); nc=d*sqrt(n/2)
    return nct.sf(c,df,nc)+nct.cdf(-c,df,nc)

def diagnostic_probability(n,a,b,p):
    prob(p)
    if n<a+b: return 0.0
    return max(0.,binom.cdf(n-b,n,p)-binom.cdf(a-1,n,p))

def diagnostic_n(a,b,p,target=.95,limit=100000):
    prob(target)
    for n in range(a+b,limit+1):
        if diagnostic_probability(n,a,b,p)>=target: return n
    raise ValueError('search limit exceeded')

def events(hr,allocation=.5,alpha=.05,power=.8):
    return ceil((norm.ppf(1-prob(alpha)/2)+norm.ppf(prob(power)))**2/(prob(allocation)*(1-allocation)*positive(log(positive(hr))**2)))

if __name__=='__main__':
    assert prevalence(.3,.05)==323
    assert prevalence(.3,.05,N=2000)==278
    assert two_means(10,5)==63
    assert t_power(63,.5)<.8<=t_power(64,.5)
    assert diagnostic_n(139,139,.2)==784
    assert diagnostic_probability(783,139,139,.2)<.95
    assert events(.7)==247
    print('7 assertions passed; exact t power:',t_power(63,.5),t_power(64,.5))
