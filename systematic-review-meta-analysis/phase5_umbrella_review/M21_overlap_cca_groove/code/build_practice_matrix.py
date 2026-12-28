#!/usr/bin/env python3
"""Build auditable 0/1 and GROOVE-style 0/1/X matrices from the M21 practice data."""
import csv
from pathlib import Path

HERE = Path(__file__).resolve().parent
DATA = HERE.parent / "data" / "practice_case"


def read_csv(name):
    with (DATA / name).open(newline="", encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))


def write_matrix(path, studies, reviews, cells):
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["Study_ID", *reviews])
        for sid in studies:
            writer.writerow([sid, *[cells[(sid, rid)] for rid in reviews]])


def main():
    reviews = read_csv("review_metadata.csv")
    reports = read_csv("primary_study_reports.csv")
    inclusions = read_csv("review_inclusions.csv")

    review_ids = [r["Review_ID"].strip() for r in reviews]
    if len(review_ids) != len(set(review_ids)) or not review_ids:
        raise ValueError("Review_ID values must be non-empty and unique.")
    cutoff = {r["Review_ID"].strip(): int(r["Search_cutoff_year"]) for r in reviews}

    report_map = {}
    report_year = {}
    study_year = {}
    for row in reports:
        rep = row["Report_ID"].strip()
        sid = row["Study_ID"].strip()
        if not rep or not sid or rep in report_map:
            raise ValueError(f"Missing or duplicated Report_ID: {rep}")
        report_map[rep] = sid
        report_year[rep] = int(row["Report_year"])
        year = int(row["Study_publication_year"])
        if sid in study_year and study_year[sid] != year:
            raise ValueError(f"Inconsistent publication year for {sid}")
        study_year[sid] = year

    memberships = set()
    seen_links = set()
    for row in inclusions:
        rid = row["Review_ID"].strip()
        rep = row["Report_ID"].strip()
        if rid not in cutoff:
            raise ValueError(f"Unknown Review_ID: {rid}")
        if rep not in report_map:
            raise ValueError(f"Unknown Report_ID: {rep}")
        link = (rid, rep)
        if link in seen_links:
            raise ValueError(f"Duplicate review-report link: {link}")
        seen_links.add(link)
        if report_year[rep] > cutoff[rid]:
            raise ValueError(f"{rep} was published after {rid}'s search cutoff.")
        memberships.add((report_map[rep], rid))

    studies = sorted(study_year)
    included_studies = sorted({sid for sid, _ in memberships})
    if studies != included_studies:
        missing = sorted(set(studies) - set(included_studies))
        extra = sorted(set(included_studies) - set(studies))
        raise ValueError(f"Registry/matrix mismatch; unused={missing}, unknown={extra}")

    binary = {}
    groove = {}
    for sid in studies:
        for rid in review_ids:
            present = (sid, rid) in memberships
            binary[(sid, rid)] = "1" if present else "0"
            groove[(sid, rid)] = (
                "1" if present else
                "X" if study_year[sid] > cutoff[rid] else
                "0"
            )

    out = Path.cwd()
    write_matrix(out / "evidence_matrix.csv", studies, review_ids, binary)
    write_matrix(out / "groove_input_matrix.csv", studies, review_ids, groove)

    total_links = len(inclusions)
    unique_memberships = len(memberships)
    print(f"Reviews: {len(review_ids)}")
    print(f"Primary studies: {len(studies)}")
    print(f"Review-report links: {total_links}")
    print(f"Unique study-review memberships: {unique_memberships}")
    print(f"Extra report rows collapsed within reviews: {total_links - unique_memberships}")
    print("Created evidence_matrix.csv and groove_input_matrix.csv")


if __name__ == "__main__":
    main()
