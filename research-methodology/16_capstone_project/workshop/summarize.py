"""Summarize fictional follow-up records without treating unknowns as failures."""
import argparse
import csv
from pathlib import Path


def summarize(path):
    with path.open(encoding="utf-8", newline="") as source:
        reader = csv.DictReader(source)
        if reader.fieldnames != ["case_id", "due", "completed"]:
            raise ValueError("Expected columns: case_id,due,completed")
        rows = list(reader)

    seen = set()
    due = completed = unknown = 0
    for row in rows:
        case_id, due_flag, status = row["case_id"], row["due"], row["completed"]
        if None in row or not case_id or case_id in seen:
            raise ValueError(f"Invalid or duplicate case identifier: {case_id!r}")
        seen.add(case_id)
        if due_flag == "0" and status == "":
            continue
        if due_flag != "1" or status not in {"0", "1", ""}:
            raise ValueError(f"Invalid follow-up status for {case_id}")
        due += 1
        completed += status == "1"
        unknown += status == ""

    known = due - unknown
    rate = f"{completed / known:.1%}" if known else "undefined"
    lower = f"{completed / due:.1%}" if due else "undefined"
    upper = f"{(completed + unknown) / due:.1%}" if due else "undefined"
    return (
        f"records={len(rows)} due={due} known={known} completed={completed} "
        f"unknown={unknown} rate={rate} bounds={lower}..{upper}"
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "path", nargs="?", type=Path, default=Path(__file__).with_name("followup.csv")
    )
    args = parser.parse_args()
    try:
        print(summarize(args.path))
    except ValueError as exc:
        parser.exit(2, f"{exc}\n")
