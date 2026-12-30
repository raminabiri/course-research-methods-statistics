"""Audit synthetic teaching data without changing the source."""
import csv
import hashlib
from collections import Counter
from pathlib import Path
import json

def audit(path):
    path = Path(path)
    with path.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    counts = Counter(r["sample_id"] for r in rows)
    def valid_age(value):
        try:
            return 0 <= int(value) <= 120
        except (ValueError, TypeError):
            return False
    return {
        "rows": len(rows),
        "duplicate_rows": sum(counts[r["sample_id"]] > 1 for r in rows),
        "invalid_age": sum(not valid_age(r["age"]) for r in rows),
        "missing_result": sum(r["result"] == "" for r in rows),
        "invalid_result": sum(r["result"] not in ("", "0", "1") for r in rows),
        "invalid_site": sum(r["site"] not in ("A", "B") for r in rows),
        "missing_id": sum(not r["sample_id"].strip() for r in rows),
        "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
    }

if __name__ == "__main__":
    path = Path(__file__).resolve().parents[1] / "data" / "synthetic.csv"
    print(json.dumps(audit(path), indent=2))
