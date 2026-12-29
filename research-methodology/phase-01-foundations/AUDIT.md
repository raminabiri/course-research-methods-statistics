# Repository audit and editorial change log — Phase 01

Date: 2026-12-29. Audited branch base: main (tree SHA `0199b624110d83520332151e98136023574993b5`).

## Original material inspected

The full GitHub files were fetched for `01_foundations/lessons/01_science_knowledge.md`, `02_philosophy_reasoning.md`, `03_paradigms_approaches.md`, `04_question_hypothesis.md`, `02_literature_review/lessons/01_search_strategy.md`, `03_review_types.md`, `04_critical_appraisal.md`, and `05_synthesis_meta_analysis.md`. Corresponding README files, both module manifests, curriculum README, reference registers, claim audit, question workbook and the redirect stubs were inspected. Both chapter folders' exercise/solution file inventories were identified; their individual contents have **not all been fully line-audited**, and no claim of such an audit is made.

## Strengths retained

- Concrete measurement-vs-interpretation example in science/knowledge.
- Hume, Popper, Kuhn, Lakatos, Feyerabend, induction, deduction and abduction already covered in depth.
- Paradigms and coherent quantitative/qualitative/mixed-method reasoning.
- Research question → operational variables and feasibility worksheet.
- Searches in PubMed with MeSH, Boolean logic, reproducibility, deduplication and study-vs-report distinction.
- Review taxonomy, contextualized appraisal, RoB 2, ROBINS-I, QUADAS-2 and GRADE; synthesis and forest plots are already introduced.
- Original long lessons, graphics, full exercise sets and answers remain untouched.

## Gaps and improvements introduced

- Stronger explicit contrast: fact/data, knowledge, belief, hypothesis, model, theory and law; distinct meanings of 'proof', scientific and statistical hypotheses.
- More explicit hypothetico-deductive reasoning, critical thinking, reproducibility versus replication, uncertainty and researcher degrees of freedom.
- A decision matrix to choose question formulations (PICO/PICOT/PECO/PCC/SPIDER/PEO) and distinguish research aims, hypotheses and estimands.
- Field-sensitive, executable PubMed teaching example with logging, tradeoffs of sensitivity vs precision and management pipeline.
- Distinction among guideline compliance, reporting completeness, risk of bias, evidence certainty and application.
- Integrated cases, assessments and worked solutions in a separate phase architecture.

## Editorial cautions

1. Original source examples occasionally say a signal produces light and then name it 'fluorescence'; luminescence and fluorescence are not synonymous. An explicit correction is included in 01.01; any future original-file update must edit that language with modality-specific precision.
2. A 2016 ROBINS-I reference is historically appropriate but does not by itself establish the most current appraisal tool choice. Consult current official guidance (including ROBINS-I version developments) before choosing an instrument.
3. No empirical finding is inferred from synthetic numerical worked examples.
4. Neither PRISMA nor its extensions should be taught as an intrinsic quality score.
5. The redirect files `01_foundations/lessons/05_variables_frameworks.md` and `02_literature_review/lessons/02_screening.md` point to consolidated active chapters; they are not missing content.
6. Existing `curriculum/manifest.json` and `navigation.json` serve the current 16-module map. This branch does not rewrite them without a complete migration; that would break navigation and other phases.
7. No existing lessons or references were deleted. A formal exhaustive comparative audit, peer review and link/DOI verification remain pending.

## Deliverables and limitations

The new phase folder adds substantive complementary teaching chapters, source links, assessments and worked answers. **It is not a certified complete replacement of every lengthy source lesson.** Subsequent editorial integration can preserve all current long-form paragraphs, merge new sections into canonical lessons, update manifests, and test navigation without loss.
