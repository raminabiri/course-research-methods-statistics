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

- 08.12: created the integrated capstone package with project charter, operational protocol template, data dictionary, synthetic review/report/primary-study/outcome registries, review-study links, synthetic review-level effect estimates, Base R structural/CCA validation script, reporting template, validation plan, exercises, solutions, references and video status. The package explicitly distinguishes the existing 08.04 screening exercise (5 included reports linked to 4 unique reviews) from newly generated synthetic study-linkage and effect data. The capstone does not fabricate AMSTAR 2/ROBIS judgments; appraisal remains pending until adequate source dossiers exist. R execution in a clean environment remains unverified.


- 08.11: created and committed 10 files on the redesign branch: lesson, PRIOR working checklist, manuscript outline, tables/figures/supplementary guidance, synthetic worked manuscript case, exercises, solutions, references and video-resource status. The lesson distinguishes PRIOR from PRISMA 2020 and from appraisal/certainty tools. The checklist file is explicitly a working summary of 27 main items; it does not reproduce all 19 official subitems and directs authors to the official EQUATOR checklist and Explanation & Elaboration before submission. No real manuscript submission or external reviewer validation is claimed.


- Repository audit of the legacy five-module phase: completed in the preceding review.
- Canonical Phase 08 directory, fixed 12-module map, and migration rules: established on the dedicated redesign branch.
- Redesigned module artifacts 08.01–08.08: created in the canonical directory. Their file presence does not imply that every external validation gate has passed.
- 08.04 screening practice dataset: synthetic record/report/review counts and linkage checks documented; no empirical inter-rater reliability study claimed.
- 08.05 AMSTAR 2 and 08.06 ROBIS: teaching materials and templates created; independent assessor calibration on real reviews remains outstanding.
- 08.07 CCA/GROOVE: teaching matrix and calculations created; official GROOVE execution and external validation remain outstanding.
- 08.08 reanalysis: comparison templates, synthetic study-level data, protocol template, and an R/metafor demonstration created. The R script has not yet been executed in a clean R environment; statistical output and package-version verification remain outstanding.
- 08.10: module folder created with lesson, interpretation framework, worked synthetic case, CSV interpretation template, exercises, solutions, references, videos status and README. The content covers effect size versus clinical importance, absolute effects, CI versus prediction interval, I²/τ², review disagreement, overlap, methodological appraisal, GRADE, intervention versus observational inference, sensitivity analyses and umbrella-review limitations. Files were committed to the redesign branch; final recursive-tree verification is pending. No external empirical validation or software execution is claimed.
- 08.09: module files created and listed on the redesign branch. Legacy M22 lesson, code demonstration, and references were inspected. The new materials distinguish Fusar-Poli/Radua evidence classes, GRADE, the original Ioannidis–Trikalinos test, Stanley et al. TESS/PSST, and an exact Poisson-binomial teaching calculation. The synthetic example has O=5, E=2.90, and an independently calculated one-sided Poisson-binomial tail probability of 0.103711875. The R script has been statically reviewed but not executed in a clean R environment. No empirical analysis or external assessor validation is claimed.
- 08.10–08.12: content migration and implementation remain pending.
- Legacy archive: retained unchanged.
