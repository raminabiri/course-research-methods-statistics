# Primary-Study Registry — Data Dictionary

## Purpose
This dictionary defines how original studies are represented and linked to included reviews. It supports overlap assessment and prevents multiple reports of one trial from being counted as distinct studies.

## Table: primary_studies.csv
One row per unique underlying primary study.

| Field | Type | Required | Definition |
|---|---|---:|---|
| Study_ID | string | Yes | Stable project identifier, e.g. S001 |
| Study_Acronym | string/NA | No | Recognized trial acronym, if available |
| First_Author | string | Yes | First author |
| Publication_Year | integer | Yes | Year of principal report |
| Registry_ID | string/NA | No | Verified trial registry identifier |
| DOI | string/NA | No | Verified DOI |
| PMID | string/NA | No | Verified PMID |
| Country | string/unknown | No | Study setting |
| Design | category | Yes | Randomized trial, non-randomized study, other |
| Population | string | Yes | Population description |
| IBS_Subtype | category/unknown | No | IBS-C, IBS-D, IBS-M, IBS-U, mixed, not reported |
| Intervention_Category | category | Yes | Probiotic, prebiotic, synbiotic, other |
| Intervention_Details | string | No | Strain/product/dose/duration where reported |
| Comparator | string | No | Comparator description |
| Sample_Size_Total | integer/unknown | No | Total randomized/enrolled sample as defined |
| Data_Status | category | Yes | SYNTHETIC or VERIFIED_REAL |

## Table: review_studies.csv
One row per unique Review_ID–Study_ID pair.

| Field | Type | Required | Definition |
|---|---|---:|---|
| Review_ID | string | Yes | Foreign key to reviews |
| Study_ID | string | Yes | Foreign key to primary studies |
| Report_ID | string | Yes | Report from which inclusion was extracted |
| Inclusion_Status | category | Yes | Included, excluded after correction, unclear |
| Locator | string | No | Page/table/appendix locator |
| Identity_Confidence | category | Yes | High, moderate, low, unresolved |
| Notes | string | No | Linkage and ambiguity notes |
| Data_Status | category | Yes | SYNTHETIC or VERIFIED_REAL |

Composite primary key: Review_ID + Study_ID, unless multiple distinct reports within the same review provide separate evidence requiring a report-level audit table.

## Study identity rules
1. A study is an underlying investigation, not each publication arising from it.
2. Multiple reports from one trial must be linked to one Study_ID.
3. Distinct trial cohorts within one article may require separate Study_IDs if they are genuinely independent.
4. A registry record alone is not automatically a completed primary study.
5. When study identity is uncertain, retain an unresolved linkage status and test alternative matrix assumptions.
6. Do not infer that two records are the same study from author and year alone.

## Matrix construction
Construct a binary matrix with rows representing unique primary studies and columns representing unique reviews:
- 1: study confirmed as included in that review.
- 0: study assessed and confirmed absent from that review.
- NA: absence cannot be determined because the relevant review information is structurally unavailable or not assessed.

Do not automatically convert structural NA values to zero. Document the chosen denominator and conduct sensitivity analysis when ambiguity can affect CCA.

## Synthetic data warning
All study IDs and bibliographic fields created for this teaching project are synthetic placeholders unless independently verified. They must not be cited as real clinical studies.
