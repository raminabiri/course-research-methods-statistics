from math import sqrt, exp, log, ceil, isclose
a,n,c,m=243,4678,319,4683
p,q=a/n,c/m
rr=p/q
se=sqrt(1/a-1/n+1/c-1/m)
ci=[exp(log(rr)+z*1.95996398454*se) for z in [-1,1]]
assert isclose(rr,.7625696751686343)
assert ceil(1/(q-p))==62
assert isclose(ci[0],.6485903778894728)
assert isclose(ci[1],.8965789954810165)
print(p,q,rr,q-p,ceil(1/(q-p)),ci)
