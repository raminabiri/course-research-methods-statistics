# Phase 05 — Validation gate (preliminary)
Status: draft; not release approval.

## Scientific review notes
- Per-protocol causal effects are not generally identified by simply excluding nonadherent participants; consider appropriate g-methods.
- Complete-case validity depends on the estimand, model and missingness structure, not MCAR alone.
- MI requires compatible imputation models, diagnostics, and MNAR sensitivity.
- Modified Poisson for binary outcomes requires appropriate robust variance; five centers are insufficient for routine large-cluster asymptotics.
- Distinguish computational, statistical and scientific validation.

## Arithmetic checks executed in Python
Six assertions passed: Rogan–Gladen examples 0.3125 and 1/7; selection bias factor 1.875; additive interaction 0.1; RERI 1; independent-test FWER 0.4012630607616213. E-values computed: 2.3660254 and 3.4142136 for RR 1.5 and 2.
These checks concern expanded teaching examples, not full repository code execution.

## Outstanding gates
- Rscript unavailable in current execution environment; R, SPSS and full workflow not executed.
- Expanded chat lessons still require migration and review.
- Independent scientific review, reference verification, desktop integration and clean-environment execution pending.
- Keep draft PR open; do not merge or label validated.
