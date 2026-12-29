import csv, hashlib, json
from pathlib import Path
from datetime import date
src=Path("data/events_synthetic.csv")
rows=list(csv.DictReader(src.open()))
out=Path("outputs"); out.mkdir(exist_ok=True)
assert len({(r["study"],r["revision"]) for r in rows})==len(rows)
for cutoff in ("2026-01-31","2026-02-28","2026-03-31"):
    latest={}
    for r in sorted(rows,key=lambda r:(date.fromisoformat(r["date"]),int(r["revision"]))):
        if r["date"]<=cutoff:
            latest[r["study"]]=r
    selected=[r for r in latest.values() if r["status"]=="included"]
    assert all(float(r["vi"])>0 for r in selected)
    path=out/f"snapshot_{cutoff}.csv"
    with path.open("w",newline="") as f:
        w=csv.DictWriter(f,fieldnames=rows[0].keys());w.writeheader();w.writerows(selected)
    manifest={"cutoff":cutoff,"studies":len(selected),"source_sha256":hashlib.sha256(src.read_bytes()).hexdigest(),"snapshot_sha256":hashlib.sha256(path.read_bytes()).hexdigest(),"synthetic":True}
    (out/f"manifest_{cutoff}.json").write_text(json.dumps(manifest,indent=2))
    print(manifest)
