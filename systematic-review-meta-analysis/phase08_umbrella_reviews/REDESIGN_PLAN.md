# Phase 08 Redesign and Migration Plan
# طرح اجرایی بازطراحی فاز 08

## 1. Governing decision

The course has exactly ten phases. This directory represents Phase 08, **Umbrella Reviews and Overviews of Reviews**. The only permitted module IDs are `08.01`–`08.12`.

The existing source archive is `../phase5_umbrella_review/`. Its P5-M18–P5-M22 labels are legacy source identifiers only. They must not appear as active module identifiers in the redesigned learning materials. No source archive is deleted during this migration.

## 2. Source-to-module migration map

| New module | Source material | Required treatment |
|---|---|---|
| 08.01 | M18: introductory concepts | Rebuild definitions and taxonomy; clarify overview vs systematic review vs meta-analysis |
| 08.02 | M18: question, eligibility, protocol, worked protocol | Expand protocol methods, registration, amendments, and feasibility |
| 08.03 | M19: search methods and search examples | Focus specifically on finding systematic reviews; distinguish review-level searching from primary-study searching |
| 08.04 | M19: deduplication, screening, decisions, PRISMA flow; selected M21 concepts | Preserve Record/Report/Review distinctions and stable IDs; include review linking and overlap-aware selection |
| 08.05 | M20: AMSTAR 2 lesson, template, worked assessment | Teach all 16 items, critical domains, evidence quotations, and overall confidence; prohibit summed scores |
| 08.06 | M20: ROBIS lesson, template, disagreement log | Teach all phases/domains and evidence-based final judgment; distinguish ROBIS from AMSTAR 2 |
| 08.07 | M21: citation matrix, CCA scripts, GROOVE-style matrix | Validate calculations; separate homemade matrix generation from actual GROOVE execution |
| 08.08 | M21: comparison/reanalysis material; selected M22 statistical content | Add harmonization, dependency, duplicate evidence, estimands, reanalysis, and sensitivity analysis |
| 08.09 | M22: evidence classes and excess-significance content | Rebuilt as a separate module; distinguishes Ioannidis-style operational classes from GRADE and appraisal tools; adds exact Poisson-binomial teaching code and explicit assumptions |
| 08.10 | M22: statistical interpretation and metaumbrella demonstration | Explain effect sizes, uncertainty, heterogeneity, prediction intervals, small-study effects, and limitations |
| 08.11 | M22: PRIOR and manuscript content | Teach PRIOR scope, the 27 main items, relevant subitems via the official checklist/E&E, manuscript structure, tables, figures, supplements and submission checks |
| 08.12 | M18–M22 exercises and capstone fragments | Build one end-to-end capstone with stable identifiers and linked deliverables |

## 3. Shared case and data model

A single capstone should connect the modules. The existing probiotic/IBS case may be retained only as a **candidate teaching scenario**, not as a pre-approved research question. Before treating it as the final capstone, assess whether enough eligible systematic reviews exist, whether the question is current, and whether the available reports permit extraction and overlap analysis.

Use stable identifiers throughout:

- `Record_ID`: a database or supplementary-search record.
- `Report_ID`: a document/report describing a review.
- `Review_ID`: the underlying systematic review; multiple reports may map to one review.
- `Study_ID`: a primary study included in one or more reviews.
- `Outcome_ID`: a specific outcome/time point/measure, defined with enough detail to prevent accidental merging.
- `Estimate_ID`: an effect estimate from a particular review, outcome, and analysis.

Never count multiple reports of one review as separate reviews. Never count multiple reports of one primary study as independent primary studies. Document uncertain links and adjudication decisions.

## 4. Required content standard for each lesson

Each `lesson.md` must include, as applicable:

1. Position in the ten-phase course and this phase's 12-module sequence.
2. Prerequisites and explicit learning outcomes.
3. Core concepts and terminology.
4. Detailed methodological explanation, including assumptions and limitations.
5. A worked example with transparent inputs and calculations.
6. A practical workflow with reproducible steps.
7. Software guidance only after the method is explained.
8. Common errors and how to detect them.
9. Interpretation and reporting guidance.
10. Summary and key takeaways.
11. Exercises linked to the learning outcomes.
12. References to primary and official sources.

Exercises must progress from conceptual understanding to guided application and independent decisions. Solutions must explain reasoning, not merely provide answers.

## 5. Software and validation requirements

- **AMSTAR 2:** use the official 16-item instrument and its critical-domain logic. No arithmetic total or percentage score.
- **ROBIS:** use the official phase/domain structure. Preserve the evidence supporting each judgment.
- **CCA:** independently verify the formula and all matrix counts; report global and pairwise calculations where relevant. Discuss the interpretive limits of categorical thresholds.
- **GROOVE:** distinguish preparation of a 0/1/X input matrix from execution of the official tool. Record actual execution evidence before marking this as validated.
- **Python:** document environment/version and include tests for duplicate rows, duplicate study reports, empty rows/columns, and known-answer matrices.
- **R/metaumbrella:** pin or record R and package versions, use a clean environment, state the source of example data, and verify outputs. A package demonstration is not a substitute for methodological appraisal.
- **Reanalysis:** predefine estimands, effect measures, direction, time points, and rules for selecting or reconciling multiple estimates. Do not treat overlapping reviews as independent observations.
- **PRIOR:** include all applicable main items and subitems, with manuscript locations and evidence of completion.

## 6. Required artifacts by module

Each module should have:
- README with purpose, prerequisites, learning outcomes, outputs, file map, and validation state;
- self-contained lesson;
- references with DOI/official URL and access/verification date where relevant;
- videos only when a reliable, directly relevant resource is available;
- exercises and worked solutions;
- practical templates/data/code only where needed;
- explicit labels for synthetic datasets and unexecuted demonstrations.

Do not add a video merely to fill a file. If no suitable video is verified, state that transparently.

## 7. Quality gates

A module is not complete merely because files exist. It must pass:

1. **Scientific accuracy:** definitions, formulas, instrument rules, and interpretations checked against primary/official sources.
2. **Scope integrity:** no content assigned to the wrong module and no accidental duplication.
3. **Internal consistency:** lesson, examples, exercises, solutions, data, and code agree.
4. **Reproducibility:** every numerical example can be independently reproduced.
5. **Pedagogical completeness:** a learner can understand the rationale before being asked to operate software.
6. **Reference integrity:** DOI/URLs resolve and actually support the statements attributed to them.
7. **Status honesty:** distinguish drafted, internally reviewed, software-tested, and externally validated.
8. **Cross-module continuity:** inputs and outputs use consistent identifiers and definitions.

## 8. Implementation sequence

1. Establish this canonical Phase 08 directory and migration rules.
2. Build modules in order from 08.01 through 08.12.
3. For each module, inspect source files, transfer useful content, rewrite gaps, and verify references/calculations.
4. After 08.04, validate the screening dataset and all Record/Report/Review links.
5. After 08.06, perform a calibration exercise for AMSTAR 2 and ROBIS; do not claim empirical reliability without actual independent ratings.
6. After 08.07, execute and independently verify CCA and GROOVE workflows.
7. After 08.08 and 08.09, execute the R demonstrations in a clean environment; then execute the 08.12 structural/CCA validator. Record R/package versions, console output, and generated files. Do not mark any script as software-tested until this evidence is committed.
8. Build the integrated capstone in 08.12 and perform a complete end-to-end audit.
9. Only after migration and verification, propose a separate repository-wide change to reconcile old phase directories and course-wide navigation. Do not silently rename or delete legacy folders.

## 9. Current status

- **Canonical architecture:** the Phase 08 directory contains the approved 12-module sequence (08.01–08.12) under the ten-phase course architecture. The legacy archive remains untouched.
- **08.01–08.03:** foundational, protocol, and review-level search materials are present. The PubMed search is an instructional example; live retrieval completeness and database syntax at execution date are not validated.
- **08.04:** the synthetic screening dataset is internally count-consistent: 22 raw records, 4 duplicates removed, 18 unique records screened, 7 title/abstract exclusions, 11 reports sought, 1 report not retrieved, 10 full texts assessed, 5 full-text exclusions, 5 included reports, and 4 unique reviews. RP01 and RP06 map to U01. These are teaching data, not empirical review results.
- **08.05–08.06:** AMSTAR 2 and ROBIS teaching materials/templates are present. No independent calibration or inter-rater reliability exercise on real reviews has been completed; examples are educational.
- **08.07:** the worked matrix has N=14, r=6, c=4 and CCA=44.44%; the synthetic capstone OUT01 matrix has N=18, r=8, c=4 and CCA=41.67%. These arithmetic results were independently recalculated from the committed CSVs. Official GROOVE execution has not been demonstrated.
- **08.08–08.09:** comparison/reanalysis and excess-significance materials and R scripts are present. The scripts have been inspected statically, but have not been executed in a clean R environment; no software output or package-version validation is claimed.
- **08.10:** interpretation framework, template, worked synthetic case, exercises, solutions, references and README are present. Examples are synthetic; no real clinical inference or external validation is claimed.
- **08.11:** PRIOR and manuscript materials are present. The checklist is explicitly a working summary of 27 main items, not a reproduction of all 19 official subitems. The official checklist and Explanation & Elaboration remain required before submission. No real manuscript submission or external reviewer validation is claimed.
- **08.12:** the integrated capstone package is present. The synthetic registries contain 4 reviews, 5 reports, 8 primary studies, 18 review–study–outcome link rows for OUT01, 4 synthetic review-effect rows, and 2 outcome definitions. Report-to-review and review/study foreign-key links were checked; no duplicate review–study pairs were found. AMSTAR 2/ROBIS judgments remain pending rather than fabricated. The Base R validator has not yet been executed in a clean R environment.
- **Scientific/methodological audit (2026-12-28):** completed a focused cross-module review of AMSTAR 2, ROBIS, PRIOR, CCA/GROOVE, excess-significance methods, interpretation examples and capstone linkage. Corrected the CCA notation/no-overlap logic in 08.07, corrected the inconsistent CCA value in the 08.10 worked case, aligned 08.04 flow-diagram guidance with PRIOR, and strengthened 08.12 report/review linkage and synthetic-data checks. Audit log: `SCIENTIFIC_METHOD_AUDIT.md`. This is not equivalent to execution of R/GROOVE or independent appraisal on real reviews.
- **Repository-level static checks:** the recursive tree contains 12 canonical module directories. All local links in the 12 module README files resolve to files in the branch; no missing README links were detected. File presence and static inspection do not establish external source validity, executable correctness, or empirical validity.
- **Independent numerical validation (2026-12-28):** executed `validation/check_synthetic_numerics.py` with Python 3.12.16 and SciPy 1.17.0 against the branch's synthetic CSV inputs with the documented corrections. CCA overall/pairwise, ROBIS template column integrity, capstone registry keys and outcome direction, exact Poisson-binomial tail, and independent FE/REML/KH calculations were checked. See `validation/EXECUTION_VALIDATION_REPORT.md` for actual outputs and limitations. No R or GROOVE execution is claimed.
- **Outstanding release gates:** verify external references against primary/official sources; execute and independently inspect all R scripts; execute the official GROOVE workflow if it is to be taught as a completed practical; perform real assessor calibration for AMSTAR 2/ROBIS; and complete an end-to-end capstone with real eligible reviews before any empirical claim or manuscript submission.
