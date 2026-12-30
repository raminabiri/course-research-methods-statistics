from math import sqrt, exp, log, ceil, isclose
a,n,c,m=482,2104,1110,4321
p,q=a/n,c/m
rr=p/q
se=sqrt(1/a-1/n+1/c-1/m)
ci=[exp(log(rr)+z*1.95996398454*se) for z in [-1,1]]
assert isclose(rr,0.8917899839002501)
assert ceil(1/(q-p))==36
assert isclose(ci[0],0.8123020329290432)
assert isclose(ci[1],0.9790562415769296)
print(p,q,rr,q-p,ceil(1/(q-p)),ci)
