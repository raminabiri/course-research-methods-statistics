# Review and Report Registry — Data Dictionary

## Purpose
This dictionary defines the review-level and report-level data required for the integrated project. It is designed to reconcile the existing M19 screening exercise with the formal data model.

## Table: reviews.csv
One row per unique review project.

| Field | Type | Required | Definition |
|---|---|---:|---|
| Review_ID | string | Yes | Stable unique ID, e.g. U001 |
| Review_Title | string | Yes | Canonical review title |
| First_Author | string | Yes | First author of principal report |
| First_Publication_Year | integer | Yes | Year of first eligible report |
| Review_Type | category | Yes | Systematic review, pairwise meta-analysis, network meta-analysis, other |
| Population_Scope | string | Yes | Population covered |
| Condition | string | Yes | Condition or diagnosis |
| Intervention_Category | category | Yes | Probiotic, prebiotic, synbiotic, mixed, other |
| Adult_Data_Separable | boolean/unknown | Yes | Whether adult data can be extracted separately |
| Search_End_Date | date/unknown | No | Last search date reported |
| Included_Study_Count | integer/unknown | No | Number of included primary studies relevant to this overview |
| Data_Status | category | Yes | SYNTHETIC or VERIFIED_REAL |
| Eligibility_Decision | category | Yes | Include, exclude, pending |
| Decision_Rationale | string | Yes | Reason supporting decision |

## Table: reports.csv
One row per publication or report.

| Field | Type | Required | Definition |
|---|---|---:|---|
| Report_ID | string | Yes | Stable unique report ID, e.g. RP001 |
| Report_Title | string | Yes | Exact report title where real; clearly marked title where synthetic |
| Authors | string | Yes | Author list or synthetic label |
| Year | integer | Yes | Publication year |
| DOI | string/NA | No | Verified DOI only; never use invented DOI as real |
| PMID | string/NA | No | Verified PMID only |
| Source_Database | string | No | Database/source of record |
| Publication_Type | category | Yes | Main report, companion report, protocol, correction, supplement, abstract |
| Full_Text_Status | category | Yes | Retrieved, not retrieved, not applicable |
| Review_ID | string | Yes | Link to unique review |
| Data_Status | category | Yes | SYNTHETIC or VERIFIED_REAL |
| Locator | string | No | Page, table, figure, supplement, or URL as appropriate |

## Table: review_reports.csv
One row per Review_ID–Report_ID relationship.

| Field | Type | Required | Definition |
|---|---|---:|---|
| Review_ID | string | Yes | Foreign key to reviews |
| Report_ID | string | Yes | Foreign key to reports |
| Report_Role | category | Yes | Main, companion, protocol, update, correction, supplement |
| Linkage_Rationale | string | Yes | Evidence that report belongs to this review |
| Linkage_Confidence | category | Yes | High, moderate, low, unresolved |

Composite primary key: Review_ID + Report_ID.

## Coding rules
- A secondary outcome paper from the same review project is normally a companion report, not a second review.
- An updated review with a new search and synthesis may require a separate Review_ID linked to the earlier review through an additional lineage field or table.
- A conference abstract and full article are separate reports if both are retained, but they must not be counted as independent reviews.
- Do not use author-year matching as the sole basis for report linkage.
- Use NA or a controlled missingness code for unavailable values; never use zero to mean missing.
- Existing M19 DOI-like and PMID-like identifiers are synthetic placeholders. Preserve their training status or replace them with clearly non-resolvable synthetic IDs before using the data in a new project package.
