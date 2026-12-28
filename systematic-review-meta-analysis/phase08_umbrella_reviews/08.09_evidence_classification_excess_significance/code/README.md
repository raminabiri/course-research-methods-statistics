# R demonstration — 08.09

## Run
Open a terminal in the module directory and run:

    Rscript code/excess_significance_demo.R

The script reads data/excess_significance_demo.csv. It uses base R only; no external package is required.

## Input columns
- study_id: unique independent-study identifier for this teaching example.
- p_value: study-level p-value used to classify statistical significance.
- power_assumed: assumed probability that the study would be statistically significant under the specified true-effect model.
- alpha: common significance threshold.

## What is calculated
- O: number of p-values below alpha.
- E: sum of the supplied study-specific powers.
- Exact Poisson-binomial distribution using dynamic programming.
- One-sided upper-tail probability P(X >= O).

## Critical limitations
The power values are supplied for teaching, not estimated from study-level raw data. The test assumes independent Bernoulli outcomes. It does not account for shared participants, multiple correlated outcomes, multiple reports of one study, or overlap between meta-analyses. A real analysis must justify the true-effect assumption, calculate power with the correct sampling model, conduct sensitivity analyses, and address dependence.

This teaching implementation is not a reproduction of the original Ioannidis–Trikalinos binomial/chi-square procedure or the TESS/PSST methods. It is an exact Poisson-binomial calculation for unequal supplied probabilities.
