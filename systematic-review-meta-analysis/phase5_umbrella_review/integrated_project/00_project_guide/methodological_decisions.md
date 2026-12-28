# Methodological Decisions and Rules

## Decision log

| ID | Decision | Rationale / implementation |
|---|---|---|
| D01 | Topic remains provisional | A feasibility search is required before claiming novelty or adequacy. |
| D02 | Population is adults with IBS | Mixed populations are eligible only when adult IBS data are separately extractable. |
| D03 | Probiotics, prebiotics, and synbiotics are separate categories | Avoids biologically and clinically unjustified pooling. |
| D04 | Review, report, and primary study are separate entities | Prevents duplicate counting and supports correct overlap assessment. |
| D05 | Dataset is synthetic | Existing practice records contain invented identifiers and must not be represented as real evidence. |
| D06 | AMSTAR 2 and ROBIS are assessed independently | They address related but distinct aspects of review quality and risk of bias. |
| D07 | No overall AMSTAR 2 numeric score | Overall confidence is assigned using the instrument's critical-domain logic. |
| D08 | GRADE is not interchangeable with review-level appraisal | Certainty is outcome-specific and requires appropriate evidence inputs. |
| D09 | ESB is conditional | Do not calculate it without study-level effect estimates, sample sizes, and explicit power assumptions. |
| D10 | PRIOR scope is limited | Use PRIOR as the reporting guideline for an overview of healthcare interventions; do not generalize it indiscriminately to all overview types. |

## Non-negotiable safeguards
1. Never invent real references, DOI, PMID, trial identifiers, or clinical estimates.
2. Label synthetic data in filenames, metadata, documentation, and report tables.
3. Preserve source values and transformations in separate fields.
4. Keep a reproducible decision log for eligibility, linkage, and data cleaning.
5. Distinguish unavailable information from a negative finding.
6. Do not infer a review's risk of bias from its AMSTAR 2 confidence category.
7. Do not infer clinical importance from statistical significance alone.
8. Do not interpret funnel-plot asymmetry or ESB as proof of publication bias or misconduct.
9. Record software versions, package versions, random seeds where relevant, and analysis parameters.
10. Validate calculations independently before publishing expected outputs.

## Open decisions
- Final search databases and search date: pending feasibility search.
- Final intervention taxonomy: pending protocol refinement.
- Final outcome hierarchy and time windows: pending feasibility review.
- Whether a real-world validation case will be included: pending selection and source verification.
