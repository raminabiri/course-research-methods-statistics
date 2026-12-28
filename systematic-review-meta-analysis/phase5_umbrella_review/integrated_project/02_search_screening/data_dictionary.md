# IP-02 Data Dictionary

## 1. Identifier namespaces

| Identifier | Entity | Example | Meaning |
|---|---|---|---|
| Record_ID | Search record | R001 | One result exported from a database/source |
| Duplicate_Record_ID | Duplicate record | D001 | A record linked to a retained canonical record |
| FullText_Assessment_ID | Assessment event | FT-001 | One full-text retrieval/eligibility assessment |
| Report_ID | Report/document | RPT001 | One identifiable report/document |
| Review_ID | Unique review | U001 | One unique systematic-review project |

Do not reuse one identifier namespace for another entity. In particular, FT-001 is not a Report_ID.

## 2. Normalized tables

### reports.csv
One row per report sought for full-text retrieval.

| Field | Definition |
|---|---|
| Report_ID | Stable normalized report ID (RPT001...) |
| FullText_Assessment_ID | Assessment event ID (FT-001...) |
| Source_Record_ID | Unique screened record that led to this report |
| Legacy_Report_ID | Original RP identifier where one existed; otherwise blank |
| Review_ID | Linked unique review only when included and linkage is supported; otherwise blank |
| Report_Title, Authors, Year | Synthetic bibliographic metadata from the source record |
| DOI_Placeholder, PMID_Placeholder | Synthetic identifiers; not resolvable references |
| Source_Database | Database/source from which the record was exported |
| Full_Text_Status | Retrieved or Not retrieved |
| Final_Decision | Include, Exclude, or Not assessed |
| Exclusion_Reason | One primary reason for full-text exclusion; blank if not excluded |
| Data_Status | Always SYNTHETIC in this package |

### reviews.csv
One row per unique included review.

| Field | Definition |
|---|---|
| Review_ID | Stable normalized review ID |
| Legacy_Review_ID | Original U identifier |
| Principal_Report_ID | Main report for this review |
| Review_Title | Canonical title from principal report |
| First_Author, First_Publication_Year | Synthetic metadata |
| Intervention_Scope | Probiotic, Prebiotic, Synbiotic, or Mixed_Prebiotic_Synbiotic |
| Adult_Data_Separable | Yes, No, or Unknown |
| Eligibility_Decision | Include |
| Data_Status | SYNTHETIC |

A review with mixed intervention scope is not a license to combine distinct intervention classes. Extract and synthesize eligible intervention categories separately.

### review_reports.csv
One row per included Review_ID–Report_ID relationship.

| Field | Definition |
|---|---|
| Review_ID | Foreign key to reviews |
| Report_ID | Foreign key to reports |
| Report_Role | Main or Companion |
| Linkage_Rationale | Evidence in the synthetic scenario supporting the relationship |
| Linkage_Confidence | High, Moderate, Low, or Unresolved |

### screening_template.csv
One row per raw record. Reviewer columns are intentionally blank for independent student screening. Duplicate records must be resolved using an auditable deduplication log before consensus screening.

### full_text_template.csv
Blank full-text assessment form. Students should create one row per report sought, not one row per database record.

## 3. Controlled values
- Reviewer decision: Include, Exclude, Unclear
- Title/abstract consensus: Retrieve, Exclude
- Full-text status: Retrieved, Not retrieved
- Final decision: Include, Exclude, Not assessed
- Data status: SYNTHETIC

## 4. Missingness
An empty field means not applicable or not linked in this training table, as defined by the field. It does not mean zero. Do not infer a Review_ID for an excluded report.

## 5. Migration notes
- Legacy U01–U05 map to normalized U001–U005.
- Legacy RP01–RP06 map to normalized RPT001–RPT006.
- The six included reports map as follows: RP01→RPT001; RP02→RPT003; RP03→RPT004; RP04→RPT005; RP05→RPT007; RP06→RPT008.
- FT-001–FT-012 remain FullText_Assessment_ID values and map in source-record order to RPT001–RPT012.
