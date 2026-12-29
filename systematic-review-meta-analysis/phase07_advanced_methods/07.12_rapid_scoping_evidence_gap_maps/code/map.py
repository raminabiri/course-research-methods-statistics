import csv
from pathlib import Path
from collections import defaultdict
with open("data/map_synthetic.csv") as f:
    rows=list(csv.DictReader(f))
tech=["PCR","LAMP","WGS"]
outcomes=["accuracy","time","cost","patient"]
cells=defaultdict(set)
for r in rows:
    assert r["technology"] in tech and r["outcome"] in outcomes
    cells[r["technology"],r["outcome"]].add(r["study"])
assert len(cells["PCR","accuracy"])==2
Path("outputs").mkdir(exist_ok=True)
with open("outputs/matrix.csv","w",newline="") as f:
    w=csv.writer(f);w.writerow(["technology"]+outcomes)
    for t in tech:w.writerow([t]+[len(cells[t,o]) for o in outcomes])
