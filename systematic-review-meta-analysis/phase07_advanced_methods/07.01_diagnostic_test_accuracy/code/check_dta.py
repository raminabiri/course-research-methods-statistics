"""Independent arithmetic check (stdlib only); not an execution of R."""
from pathlib import Path
import csv
import math

def wilson(x,n,z=1.959963984540054):
    p=x/n
    den=1+z*z/n
    center=(p+z*z/(2*n))/den
    half=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/den
    return max(0,center-half),min(1,center+half)

def divide(a,b):
    return a/b if b else (math.inf if a else math.nan)

def metrics(tp,fn,fp,tn):
    assert all(isinstance(n,int) and n>=0 for n in (tp,fn,fp,tn))
    d,h=tp+fn,fp+tn
    assert d>0 and h>0
    se,sp=tp/d,tn/h
    return dict(Se=se,Sp=sp,PPV=divide(tp,tp+fp),NPV=divide(tn,tn+fn),
                LRpos=divide(se,1-sp),LRneg=divide(1-se,sp),
                DOR=divide(tp*tn,fp*fn),SeCI=wilson(tp,d),SpCI=wilson(tn,h))

def main():
    path=Path(__file__).resolve().parents[1]/"data"/"dta_synthetic.csv"
    with path.open(newline="",encoding="utf8") as f:
        rows=list(csv.DictReader(f))
    assert len(rows)==8 and len({r["study_id"] for r in rows})==8
    m={r["study_id"]:metrics(*(int(r[c]) for c in ("TP","FN","FP","TN"))) for r in rows}
    a=m["S01"]; b=m["S08"]
    for key,expected in dict(Se=80/90,Sp=90/110,PPV=.8,NPV=.9,LRpos=44/9,LRneg=11/81,DOR=36).items():
        assert math.isclose(a[key],expected,rel_tol=1e-12),(key,a[key],expected)
    assert b["Sp"]==1 and math.isinf(b["LRpos"]) and math.isinf(b["DOR"])
    assert abs(b["SpCI"][0]-.9124)<.0002
    assert math.isclose(m["S04"]["Sp"],.75)
    for k,v in m.items():
        print(k, v)
    for prevalence in [.1,.01]:
        odds=prevalence/(1-prevalence)
        post=lambda lr: odds*lr/(1+odds*lr)
        print("prevalence:",prevalence,"P(D|+)=",post(a["LRpos"]),"P(D|-)=",post(a["LRneg"]))
    print("PASS: independent arithmetic and data checks; R not tested by this script.")
if __name__=="__main__":
    main()
