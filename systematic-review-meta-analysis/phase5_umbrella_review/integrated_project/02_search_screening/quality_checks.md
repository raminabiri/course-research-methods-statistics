# IP-02 Quality Checks and Validation

## 1. Source-data arithmetic
- Raw records: 22.
- Duplicate records: 4 (3 near-duplicates; 1 exact duplicate).
- Unique records screened: 18.
- Title/abstract exclusions: 6.
- Reports sought: 12.
- Reports not retrieved: 1.
- Full-text reports assessed: 11.
- Full-text exclusions: 5.
- Included reports: 6.
- Unique included reviews: 5.

All flow equations balance:
- 22 − 4 = 18 records screened.
- 18 − 6 = 12 reports sought.
- 12 − 1 = 11 reports assessed.
- 11 − 5 = 6 reports included.
- Six included reports link to five unique reviews.

## 2. Reviewer agreement
The source file contains 18 independent reviewer pairs:
- Exact agreement: 15/18 (83.33%).
- Disagreements: 3/18 (16.67%): R006, R015, R017.
- Cohen's kappa using the three nominal categories Include, Exclude, and Unclear: κ = 0.693 (unweighted; based on the original independent ratings, before consensus).

This statistic is descriptive for this small synthetic exercise. It should not be interpreted as a stable estimate of reviewer reliability or as a substitute for documenting how disagreements were resolved.

## 3. Registry integrity
- Every normalized Report_ID is unique.
- Every FullText_Assessment_ID is unique.
- Each included report links to exactly one Review_ID.
- Each included Review_ID has at least one linked report.
- RPT001 and RPT008 link to U001; this explains why 6 reports represent 5 reviews.
- RPT010 is Not retrieved and Not assessed; it is not a full-text exclusion.
- Excluded and not-assessed reports have no Review_ID.
- All DOI/PMID values are explicitly synthetic placeholders.

## 4. Methodological caveats
1. The dataset is entirely synthetic. It cannot support any clinical inference about IBS, probiotics, prebiotics, or synbiotics.
2. The source records include a mixed prebiotic/synbiotic review. Any future extraction must separate intervention-specific estimates; do not pool them into a single category.
3. The review registry contains only the five included synthetic reviews. The report registry contains all 12 full-text reports sought, including excluded and not-retrieved reports.
4. The three reviewer disagreements remain visible in the original M19 decision file. Consensus must never overwrite independent votes.
5. A report-level PRISMA count and a review-level included count are different quantities.

## 5. Validation scope
The arithmetic and referential logic above were independently checked against the M19 source CSV files and the normalized tables created in this package. This is a structural validation of the synthetic teaching data, not a validation of real publications or clinical evidence.
