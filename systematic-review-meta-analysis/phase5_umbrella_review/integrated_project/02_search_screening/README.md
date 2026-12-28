# IP-02 — Search, Screening and Review Registry

## Purpose
This work package converts the synthetic M19 screening exercise into a normalized, auditable registry that can be used as the input to IP-03 (AMSTAR 2/ROBIS) and IP-04 (overlap analysis).

## Data provenance and limitations
All records, titles, authors, DOI-like strings, PMID-like strings, decisions, and review/report relationships in this package are **synthetic training data**. They are not real publications and must not be resolved, cited, or interpreted as clinical evidence. The source exercise is maintained in:
`../M19_question_search_selection/data/umbrella_screening_practice/` (relative to the Phase 5 directory; see the course repository path).

The original M19 files are preserved. This package standardizes their structure; it does not replace the original teaching exercise.

## Unit definitions
- **Record:** a database/source result; duplicates can exist across sources.
- **Report:** a document sought or assessed at full text.
- **Review:** one unique systematic-review project, potentially represented by multiple reports.

A report identifier is not a full-text assessment identifier. In this package, `Report_ID` identifies a report; `FullText_Assessment_ID` identifies the screening event/status for that report.

## Folder structure
- `student/`: blank forms only; use the raw M19 records as the source dataset.
- `answer_key/`: normalized instructor key and derived counts.
- `data_dictionary.md`: field definitions, controlled values, and migration rules.
- `quality_checks.md`: arithmetic and logical validation results.

## Reproducible flow counts
- Records identified: 22
- Duplicate records removed: 4
- Records screened: 18
- Records excluded at title/abstract: 6
- Reports sought for retrieval: 12
- Reports not retrieved: 1
- Reports assessed at full text: 11
- Reports excluded after full-text assessment: 5
- Reports included: 6
- Unique reviews included: 5

The distinction between 6 included reports and 5 unique reviews is essential: two reports are linked to review U001.

## Important implementation decisions
1. The source identifiers U01–U05 and RP01–RP06 are retained as legacy identifiers in the source files, but the normalized registry uses U001–U005 and RPT001–RPT006 onward.
2. `FT-001` to `FT-012` are assessment IDs, not report IDs.
3. A report that could not be retrieved remains a report sought for retrieval; it is not classified as an ineligible report.
4. The review covering prebiotics and synbiotics is coded as a mixed-scope review. Its intervention-specific evidence must be separated during extraction; the two intervention classes must not be pooled into one effect.
5. The three reviewer disagreements are preserved as independent votes. Consensus is stored in a separate field.

## Public-repository warning
The `answer_key/` folder is separated from student templates for instructional organization, not access control. If the repository is public, these answer files are publicly readable. Do not place confidential examination keys here.

## Next dependency
IP-03 may begin only after the review/report registry and its identifiers are accepted. AMSTAR 2 and ROBIS assessments must attach to unique reviews/reports using these stable IDs.
