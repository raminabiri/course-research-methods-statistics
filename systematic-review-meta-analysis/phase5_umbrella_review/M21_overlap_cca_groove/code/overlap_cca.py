#!/usr/bin/env python3
"""Educational calculation of overall and pairwise Corrected Covered Area."""
import argparse
import csv
import itertools
import sys


def load_matrix(path):
    with open(path, newline="", encoding="utf-8-sig") as handle:
        reader = csv.DictReader(handle)
        if not reader.fieldnames or len(reader.fieldnames) < 3:
            raise ValueError("CSV needs Study_ID and at least two review columns.")
        id_col = reader.fieldnames[0]
        reviews = reader.fieldnames[1:]
        rows = {}
        for line_no, row in enumerate(reader, start=2):
            study_id = (row.get(id_col) or "").strip()
            if not study_id:
                raise ValueError("Missing Study_ID at line " + str(line_no))
            if study_id in rows:
                raise ValueError("Duplicate Study_ID: " + study_id)
            values = {}
            for review in reviews:
                raw = (row.get(review) or "").strip()
                if raw not in ("0", "1"):
                    raise ValueError("Expected 0/1 at line " + str(line_no) + ", column " + review)
                values[review] = int(raw)
            if sum(values.values()) == 0:
                raise ValueError("Study " + study_id + " is absent from every review.")
            rows[study_id] = values
    return reviews, rows


def cca_for(reviews, rows):
    r = len(rows)
    c = len(reviews)
    n = sum(rows[s][review] for s in rows for review in reviews)
    denominator = r * c - r
    if r == 0 or c < 2 or denominator <= 0:
        raise ValueError("CCA requires at least one study and two reviews.")
    return {"r": r, "c": c, "N": n, "cca": 100.0 * (n - r) / denominator}


def pairwise(reviews, rows):
    results = []
    for a, b in itertools.combinations(reviews, 2):
        subset = {
            sid: {a: vals[a], b: vals[b]}
            for sid, vals in rows.items() if vals[a] or vals[b]
        }
        stats = cca_for([a, b], subset)
        shared = sum(1 for vals in subset.values() if vals[a] and vals[b])
        only_a = sum(1 for vals in subset.values() if vals[a] and not vals[b])
        only_b = sum(1 for vals in subset.values() if vals[b] and not vals[a])
        results.append({
            "review_a": a, "review_b": b, **stats,
            "shared_studies": shared, "only_a": only_a, "only_b": only_b
        })
    return results


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("csv_file")
    parser.add_argument("--pairs-output")
    args = parser.parse_args()
    try:
        reviews, rows = load_matrix(args.csv_file)
        overall = cca_for(reviews, rows)
        print("Overall CCA")
        print("Reviews (c):", overall["c"])
        print("Unique studies (r):", overall["r"])
        print("Total occurrences (N):", overall["N"])
        print("CCA: {:.2f}%".format(overall["cca"]))
        pairs = pairwise(reviews, rows)
        print("\nPairwise CCA")
        for item in pairs:
            print("{} vs {}: CCA={:.2f}%, shared={}, only {}={}, only {}={}".format(
                item["review_a"], item["review_b"], item["cca"],
                item["shared_studies"], item["review_a"], item["only_a"],
                item["review_b"], item["only_b"]))
        if args.pairs_output:
            fields = ["review_a", "review_b", "r", "c", "N", "cca",
                      "shared_studies", "only_a", "only_b"]
            with open(args.pairs_output, "w", newline="", encoding="utf-8") as handle:
                writer = csv.DictWriter(handle, fieldnames=fields)
                writer.writeheader()
                writer.writerows(pairs)
            print("\nSaved:", args.pairs_output)
    except (OSError, ValueError, KeyError) as exc:
        print("ERROR:", exc, file=sys.stderr)
        raise SystemExit(2)


if __name__ == "__main__":
    main()
