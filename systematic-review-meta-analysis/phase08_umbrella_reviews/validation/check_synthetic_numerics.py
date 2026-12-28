#!/usr/bin/env python3
"""Independent numerical checks of the synthetic Phase 08 teaching CSVs.
Run from any directory with Python 3. Standard library; SciPy optional for REML.
This is NOT execution of R, metafor or GROOVE.
"""
import csv
import itertools
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
P7 = ROOT / "08.07_overlap_matrix_cca_groove"
P8 = ROOT / "08.08_reanalysis_comparison_meta_analyses"
P9 = ROOT / "08.09_evidence_classification_excess_significance"
P12 = ROOT / "08.12_complete_umbrella_review_project" / "data"

def read(path):
    with path.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    assert rows and all(None not in row and None not in row.values() for row in rows), path
    return rows

def cca(sets):
    union = set().union(*sets)
    r, c, n = len(union), len(sets), sum(map(len, sets))
    if r == 0 or c < 2 or any(not s for s in sets):
        raise ValueError("Empty study union/review or fewer than two reviews")
    return r, c, n, 100 * (n-r)/(r*(c-1))

def overlaps(sets, expected, pairs):
    result = cca(list(sets.values()))
    assert result[:3] == expected[:3] and math.isclose(result[3], expected[3])
    print(f"r={result[0]}, c={result[1]}, N={result[2]}, CCA={result[3]:.8f}%")
    for ((a, x), (b, y)), target in zip(itertools.combinations(sets.items(), 2), pairs, strict=True):
        val = cca([x, y])[3]
        assert math.isclose(val, target)
        # For a pair, CCA is the intersection/union percentage.
        assert math.isclose(val, 100*len(x & y)/len(x | y))
        print(f"  {a}-{b}: {val:.8f}%")

def key(rows, k):
    vals = [r[k] for r in rows]
    assert all(v.strip() for v in vals) and len(vals) == len(set(vals))
    return set(vals)

def main():
    print("Python", sys.version.split()[0])
    # Known answer and failure cases for CCA.
    assert cca([{"A"}, {"B"}])[-1] == 0
    assert cca([{"A", "B"}, {"A", "B"}])[-1] == 100
    for invalid in [[{"A"}], [set(), set()], [set(), {"A"}]]:
        try:
            cca(invalid)
        except ValueError:
            pass
        else:
            raise AssertionError("Invalid matrix accepted")
    print("CCA edge cases: PASS")
    rows = read(P7 / "practice_overlap_matrix.csv")
    key(rows, "Review_ID")
    assert all(v in {"0","1"} for row in rows for k,v in row.items() if k != "Review_ID")
    sets = {row["Review_ID"]: {k for k,v in row.items() if k != "Review_ID" and v == "1"} for row in rows}
    print("08.07 practice CCA")
    overlaps(sets, (6,4,14,800/18), [40,60,100/6,100/6,50,40])
    # ROBIS template is a true 16-column CSV with distinct judgment rows.
    robis = read(ROOT / "08.06_risk_of_bias_robis" / "robis_assessment_template.csv")
    assert all(len(row)==16 and row["Consensus_Status"]=="Pending" and row["Phase"] in {"Phase1","Phase2","Phase3"} for row in robis)
    assert sum(row["Question_ID"]=="JUDGMENT" for row in robis)==6
    print(f"08.06 ROBIS CSV: {len(robis)} rows, 16 fields; 6 judgment rows: PASS")
    template = read(P7 / "overlap_matrix_template.csv")
    assert all(v=="" for row in template for k,v in row.items() if k!="Review_ID")
    print("08.07 blank template: PASS")
    rev, rep, stu, lin, out, eff = [read(P12 / name) for name in ("review_registry.csv","report_registry.csv","primary_study_registry.csv","review_study_links.csv","outcome_registry.csv","review_effects_synthetic.csv")]
    assert all(row["Data_Status"]=="SYNTHETIC" for rows in (rev,rep,stu,lin,out,eff) for row in rows)
    rids, pids, sids, oids = [key(rows,k) for rows,k in ((rev,"Review_ID"),(rep,"Report_ID"),(stu,"Study_ID"),(out,"Outcome_ID"))]
    key(eff,"Estimate_ID")
    assert (len(rev),len(rep),len(stu),len(lin),len(out),len(eff))==(4,5,8,18,2,4)
    assert all(row["Review_ID"] in rids for row in rep)
    mapping={row["Report_ID"]:row["Review_ID"] for row in rep}
    om={row["Outcome_ID"]:row for row in out}
    triples=set()
    for row in lin:
        a,b,c=row["Review_ID"],row["Study_ID"],row["Outcome_ID"]
        assert a in rids and b in sids and c in oids and row["Source_Report_ID"] in pids and mapping[row["Source_Report_ID"]]==a and row["Membership"]=="1"
        assert (a,b,c) not in triples
        triples.add((a,b,c))
    for row in eff:
        assert row["Review_ID"] in rids and row["Report_ID"] in pids and mapping[row["Report_ID"]]==row["Review_ID"]
        assert row["Outcome_ID"] in oids and row["Effect_Measure"]==om[row["Outcome_ID"]]["Effect_Measure"] and row["Timepoint"]==om[row["Outcome_ID"]]["Time_Window"]
        vals=[float(row[k]) for k in ("CI_Lower","Estimate","CI_Upper","SE_Log_Estimate")]
        assert all(math.isfinite(v) and v>0 for v in vals) and vals[0]<=vals[1]<=vals[2]
    assert om["OUT01"]["Outcome_Name"].startswith("Failure to achieve") and om["OUT01"]["Direction"]=="Below 1 favors intervention"
    print("08.12 registry / foreign keys / direction: PASS")
    sets={a:{b for x,b,c in triples if x==a and c=="OUT01"} for a in sorted(rids)}
    overlaps(sets, (8,4,18,1000/24), [50,200/7,300/7,100/7,50,12.5])
    rows=read(P9/"data/excess_significance_demo.csv")
    key(rows,"study_id")
    powers=[float(row["power_assumed"]) for row in rows]
    alpha={float(row["alpha"]) for row in rows}
    assert alpha=={0.05}
    observed=sum(float(row["p_value"])<0.05 for row in rows)
    expected=sum(powers)
    # Enumerate all 2^k possible significance patterns (independent from R DP).
    pmf=[0.]*(len(rows)+1)
    for pattern in itertools.product((0,1), repeat=len(rows)):
        pmf[sum(pattern)]+=math.prod(p if x else 1-p for p,x in zip(powers,pattern))
    tail=sum(pmf[observed:])
    assert math.isclose(sum(pmf),1) and observed==5 and math.isclose(expected,2.9) and math.isclose(tail,0.103711875)
    print(f"08.09 Poisson-binomial O={observed}, E={expected:.2f}, P(X>=O)={tail:.9f}: PASS")
    rows=read(P8/"data/reanalysis_demo_data.csv")
    key(rows,"Study_ID")
    assert len({(row["Outcome_ID"],row["Comparison_ID"],row["Timepoint"],row["Effect_measure"],row["Effect_direction"]) for row in rows})==1
    y=[float(row["yi"]) for row in rows]
    v=[float(row["sei"])**2 for row in rows]
    def stats(tau2):
        w=[1/(a+tau2) for a in v]
        mu=sum(a*b for a,b in zip(w,y))/sum(w)
        q=sum(a*(b-mu)**2 for a,b in zip(w,y))
        return mu,1/sum(w),q
    mu,var,q=stats(0)
    print(f"08.08 fixed-effect logRR={mu:.8f}, SE={math.sqrt(var):.8f}, RR={math.exp(mu):.8f}, Q={q:.8f}")
    try:
        import scipy
        from scipy.optimize import minimize_scalar
        from scipy.stats import norm,t
    except ImportError:
        print("Optional independent REML/Knapp-Hartung check skipped (SciPy unavailable).")
        return
    # Profile restricted negative log likelihood (up to additive constants).
    def obj(tau2):
        return .5*(sum(math.log(a+tau2) for a in v)+math.log(sum(1/(a+tau2) for a in v))+stats(tau2)[2])
    res=minimize_scalar(obj,bounds=(0,1),method="bounded",options={"xatol":1e-13})
    assert res.success
    tau2=0. if obj(0)<=res.fun else res.x
    mu,var,q=stats(tau2)
    se=math.sqrt(var*q/(len(y)-1))
    crit=t.ppf(.975,len(y)-1)
    lo,hi=math.exp(mu-crit*se),math.exp(mu+crit*se)
    fe,varfe,_=stats(0); z=norm.ppf(.975)
    print(f"SciPy {scipy.__version__}; FE RR 95% normal CI [{math.exp(fe-z*math.sqrt(varfe)):.8f}, {math.exp(fe+z*math.sqrt(varfe)):.8f}]")
    print(f"08.08 independent REML tau2={tau2:.8f}, RR={math.exp(mu):.8f}, KH SE(logRR)={se:.8f}, KH 95% CI [{lo:.8f}, {hi:.8f}]")
    print("These are independent calculations, not metafor execution; no package-version or plot validation.")

if __name__=="__main__":
    main()
