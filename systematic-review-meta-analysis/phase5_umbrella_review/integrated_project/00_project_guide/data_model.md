# Data Model

## Entity model
The project separates three bibliographic levels:

1. **Review** — one unique systematic review project.
2. **Report** — one publication or document reporting some or all of that review.
3. **Primary study** — one unique original study included in one or more reviews.

A review may have multiple reports. A primary study may appear in multiple reviews. The many-to-many relationship between reviews and primary studies is represented by a junction table.

## Core tables

| Table | Primary key | Foreign keys | Purpose |
|---|---|---|---|
| reviews | Review_ID | — | One row per unique review |
| reports | Report_ID | — | One row per report/publication |
| review_reports | Review_ID + Report_ID | Review_ID, Report_ID | Links reports to reviews |
| primary_studies | Study_ID | — | One row per unique primary study |
| review_studies | Review_ID + Study_ID | Review_ID, Study_ID | Records study inclusion in a review |
| outcomes | Outcome_ID | — | Outcome definitions and measurement metadata |
| effect_estimates | Estimate_ID | Review_ID, Report_ID, Outcome_ID | Review-level pooled estimates |
| amstar2 | Assessment_ID | Review_ID, Report_ID | Item-level AMSTAR 2 judgments |
| robis | Assessment_ID | Review_ID, Report_ID | Domain-level ROBIS judgments |
| esb_inputs | Input_ID | Review_ID, Outcome_ID | Inputs for eligible excess-significance analyses |

## Key integrity rules
- IDs must be stable, unique, and never recycled.
- A Report_ID links to exactly one Review_ID in this project model.
- A Study_ID represents a unique underlying primary study, not a report of that study.
- The same Study_ID may link to multiple Review_IDs.
- Do not identify primary studies by author-year alone where ambiguity exists. Use a stable project ID and retain bibliographic identifiers as attributes.
- Missing values must be coded distinctly from zero, not applicable, or not reported.
- Every extracted estimate must retain its source Report_ID and page/table/figure locator where available.
- Every derived field must have a documented transformation rule.

## Synthetic data
For synthetic records, include Data_Status=SYNTHETIC and Source_Status=TRAINING_PLACEHOLDER. Any DOI-like or PMID-like strings in the existing M19 exercise data are placeholders and must not be treated as resolvable citations.

## Relationship diagram
```text
REVIEWS 1 ---- many REVIEW_REPORTS many ---- 1 REPORTS

REVIEWS 1 ---- many REVIEW_STUDIES many ---- 1 PRIMARY_STUDIES

REVIEWS 1 ---- many EFFECT_ESTIMATES many ---- 1 OUTCOMES
REPORTS 1 ---- many EFFECT_ESTIMATES

REVIEWS 1 ---- many AMSTAR2
REVIEWS 1 ---- many ROBIS
```

The diagram is conceptual. A database implementation may add composite uniqueness constraints and audit tables.
