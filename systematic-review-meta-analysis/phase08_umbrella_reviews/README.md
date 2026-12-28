# Phase 08 — Umbrella Reviews and Overviews of Reviews
# فاز 08 — آمبرلا ریویو و مرور مرورها

> This directory is the canonical Phase 08 location under the approved ten-phase course architecture. The legacy `phase5_umbrella_review` directory is retained as a source archive during migration; its old identifiers are not valid identifiers for the redesigned course.

## Fixed course architecture

This phase is **Phase 08 of exactly 10 phases**. Its module identifiers are exclusively `08.01` through `08.12`. Do not use `P5-M18`–`P5-M22`, `8.1`, or any legacy numbering in new learning materials, filenames, headings, examples, or cross-references.

## Learning outcomes

By the end of this phase, learners should be able to:

1. Distinguish an overview of reviews from a systematic review of primary studies and from meta-analysis as a statistical synthesis method.
2. Formulate an answerable overview question and develop a transparent protocol.
3. Search for, identify, link, and select systematic reviews and reports reproducibly.
4. Assess methodological quality and risk of bias using AMSTAR 2 and ROBIS without conflating their purposes.
5. Identify overlap among primary studies, calculate and interpret CCA, and use GROOVE appropriately.
6. Compare existing meta-analyses and conduct defensible reanalysis while accounting for dependence and duplicated evidence.
7. Assess evidence credibility, excess significance, small-study effects, heterogeneity, prediction intervals, and certainty without treating these as interchangeable constructs.
8. Interpret findings at outcome level and report an overview transparently using PRIOR.
9. Complete an end-to-end umbrella review project with an auditable evidence trail.

## Fixed module map

| ID | Module title | Core scope |
|---|---|---|
| 08.01 | Introduction to Umbrella Reviews and Overviews of Reviews | Definitions, purpose, scope, taxonomy, strengths and limitations |
| 08.02 | Research Questions and Protocol Development for Umbrella Reviews | Question frameworks, eligibility, protocol, registration, amendments |
| 08.03 | Search Strategies for Systematic Reviews | Databases, search concepts, filters, supplementary searching, reproducibility |
| 08.04 | Selection and Overlap of Systematic Reviews | Record/report/review distinctions, screening, linking, inclusion decisions |
| 08.05 | Methodological Quality Assessment with AMSTAR 2 | 16 items, critical domains, overall confidence, evidence-based judgments |
| 08.06 | Risk of Bias Assessment with ROBIS | Relevance, four domains, phase 3 judgment, supporting evidence |
| 08.07 | Overlap Matrix, Corrected Covered Area and GROOVE | Citation matrix, CCA, pairwise overlap, GROOVE workflow and limitations |
| 08.08 | Reanalysis and Comparison of Existing Meta-analyses | Data harmonization, effect measures, dependence, reanalysis and sensitivity analysis |
| 08.09 | Evidence Classification and Excess Significance | Credibility frameworks, excess significance, small-study effects, limitations |
| 08.10 | Statistical and Methodological Interpretation of Umbrella Reviews | Effect estimates, uncertainty, heterogeneity, prediction intervals, GRADE distinctions |
| 08.11 | Reporting with PRIOR and Manuscript Preparation | PRIOR items, transparent reporting, tables, figures, manuscript structure |
| 08.12 | Complete Umbrella Review Project | Integrated protocol-to-manuscript capstone and reproducibility audit |

## Standard module structure

Each module should contain the following files where relevant:

```text
08.xx_module-name/
├── README.md
├── lesson.md
├── references.md
├── videos.md
├── exercises.md
├── solutions.md
├── practical/
│   ├── README.md
│   └── templates/
├── data/
└── code/
```

Create `practical/`, `data/`, or `code/` only when there is real content to place in them. Do not create empty directories. Every module README must state prerequisites, learning outcomes, deliverables, files, and validation status.

## Teaching and evidence rules

- Teach the scientific and methodological rationale before software instructions.
- Distinguish a review, a report of a review, a primary study, and an outcome. Preserve stable identifiers across files.
- Never treat AMSTAR 2 as a summed score or percentage. Never treat ROBIS as a substitute for AMSTAR 2.
- Keep methodological quality, risk of bias, certainty of evidence, statistical significance, and evidence credibility conceptually separate.
- CCA is a descriptive overlap measure, not a measure of review quality, certainty, or independence. Explain its numerator, denominator, assumptions, and limitations.
- A generated 0/1/X matrix is not evidence that GROOVE has been executed. Record the actual software/version, inputs, settings, and output when claiming execution.
- Do not pool summary estimates from overlapping reviews as if they were independent. Explain dependence and the estimand before any reanalysis.
- PRIOR is a reporting guideline, not a critical-appraisal or risk-of-bias instrument. Teach all applicable items and subitems with practical examples.
- Clearly label synthetic data and fictional case studies. Never present them as empirical findings.
- Cite primary methodological sources and current official manuals. Verify links, versions, and access dates before release.
- Separate procedures that have been taught from procedures that have been executed and validated.

## Migration status

The legacy materials in `../phase5_umbrella_review/` have been audited and mapped to the 12 modules. Migration is staged: source files are not deleted or renamed until their content has been transferred, checked, and cross-referenced. The old directory remains explicitly non-canonical until a later repository-wide architecture migration.

See [REDESIGN_PLAN.md](REDESIGN_PLAN.md) for the migration map, quality gates, and implementation sequence.
