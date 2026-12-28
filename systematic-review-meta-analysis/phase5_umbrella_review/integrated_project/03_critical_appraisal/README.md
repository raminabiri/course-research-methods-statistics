# IP-03 — Critical Appraisal of Included Reviews

## Purpose
Create an auditable, independent assessment of the five synthetic reviews retained in IP-02 using AMSTAR 2 and ROBIS.

## Critical limitation
The IP-02 registry contains synthetic bibliographic metadata and eligibility decisions, but does not contain the full methodological text, protocols, search strategies, appendices, or complete results of the five reviews. Therefore **no AMSTAR 2 item judgment, AMSTAR 2 overall confidence category, ROBIS domain judgment, or ROBIS overall risk-of-bias judgment is currently supportable** for U001–U005.

Blank assessment rows are intentional. Do not fill them from titles, abstracts, assumptions, or the M20 worked example.

## Assessment unit
The unit is the unique review (Review_ID), not the report. U001 has two linked reports (RPT001 and RPT008); both must be inspected as potentially complementary reports of one review project. They must not be treated as two independent reviews.

## Folder contents
- `assessment_protocol.md`: workflow, roles, evidence rules, and adjudication.
- `evidence_availability_register.csv`: required documents and current availability for each review.
- `amstar2_assessments_blank.csv`: two independent assessor rows for each of 16 AMSTAR 2 items per review.
- `robis_domain_assessments_blank.csv`: two independent assessor rows for relevance, four domains, and overall judgment per review.
- `robis_signaling_questions_template.csv`: blank expansion template; create one row for every signaling question in the current official ROBIS form.
- `evidence_log_template.csv`: evidence and disagreement audit trail.
- `assessment_status.csv`: current status and release gate for each review.

## AMSTAR 2 safeguards
- The seven critical domains are items 2, 4, 7, 9, 11, 13, and 15.
- Do not calculate a sum, percentage, mean, or numeric quality score.
- Assign overall confidence only after all item judgments are supported and the official decision rules are applied.
- Record the version/date of the official tool used.

## ROBIS safeguards
- Stage 1 relevance, Stage 2 four domains, and Stage 3 overall risk of bias must remain distinct.
- For each domain, answer all signaling questions in the current official form before assigning the domain judgment.
- Do not derive the overall judgment by counting domains.
- Record the version/date of the official tool used.

## Status
IP-03 infrastructure and evidence-readiness assessment are established. Actual appraisal is pending receipt and review of the synthetic full-text evidence dossiers. This package deliberately contains no invented appraisal results.
