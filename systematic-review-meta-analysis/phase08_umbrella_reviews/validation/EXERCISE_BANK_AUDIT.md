# Exercise bank audit — Phase 08

## Structural acceptance

All twelve modules have 30 numbered exercises and 30 corresponding numbered solutions (360 pairs). Modules 08.01–08.06 were checked after their respective expansion commits; modules 08.07–08.12 were read back and checked in the final structural audit. Module 08.02 combines answers 8 and 9 in one heading; both numbers were counted. Structural acceptance does not imply independent scientific peer review.

## Numerical spot checks

- 08.07: CCA for A={1,2,3}, B={2,3,4}, C={3,4,5}: 40%; pairwise 50%, 20%, 50%. Removing a disjoint review in exercise 23 changes CCA from 25% to 100%.
- 08.08: inverse variance weighted mean for effects -0.2 and -0.4 with weights 100 and 25: -0.24; SE 0.0894427; Q 0.8; normal RR interval approximately [0.660,0.937].
- 08.09: independent Bernoulli probabilities 0.2,0.3,0.4 yield P(X>=2)=0.212; 20 independent null tests at alpha .05 yield familywise error 0.641514.
- 08.10: OR 0.5 at baseline risk 0.4 implies treated risk 0.25, RR 0.625. RR 0.8 at baseline risk 0.1 implies ARR 0.02.
- 08.12: r=8,c=4,N=18 gives CCA 41.6667%.

These are spot checks, not a complete independent review of every answer.

## Release limitations

Writing and structural checks complete. Independent methodological review of the expanded exercise bank, complete bibliography/link verification, clean R execution, official GROOVE workflow execution, assessor calibration using real reviews, and a real-data capstone remain open. Synthetic datasets must not be used to draw clinical conclusions. No merge to main is authorized by this report.
