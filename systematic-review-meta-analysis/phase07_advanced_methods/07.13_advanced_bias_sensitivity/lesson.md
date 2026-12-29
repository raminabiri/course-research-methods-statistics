# 07.13 Advanced Bias Assessment and Sensitivity Frameworks
## 01–05 Missing evidence and small-study effects
Distinguish study-level bias, missing studies, missing outcomes and retrieval bias. MCAR/MAR/MNAR are conceptual missingness mechanisms, not identifiable from published studies alone. Funnel asymmetry is not proof of publication bias. Egger regresses standardized effect on precision; low power with few studies, heterogeneity and mathematical coupling limit interpretation. Contour-enhanced funnel plots show significance regions around the null, not around the pooled estimate. Ten studies is a heuristic, not a guarantee.
## 06 Selection models
Under random effects y_i ~ N(mu,vi+tau²). Observed density is f(y)w(y,vi)/integral(f(u)w(u,vi)du). In the educational two-sided step model, w=1 for p<.05 and q otherwise. For fixed q, the denominator is P(significant)+q P(nonsignificant), with significance defined using sampling SE, not total SD. Fit mu and tau by maximum likelihood; vary q as sensitivity, not an estimate of actual publication probability. Example 20 significant and 80 nonsignificant, q=.25: expected published counts 20 and 20.
## 07 Copas
y=mu+u+s*epsilon; selection latent z=a+b/s+delta, observed if z>0; corr(epsilon,delta)=rho. Parameters weakly identified; use sensitivity grid. No Copas fit implemented here.
## 08 PET-PEESE
Weighted regression of y on SE (PET) or variance (PEESE), intercept extrapolates to perfect precision. Heterogeneity, coupling and extrapolation limit validity. Report both as sensitivity, not automatic correction.
## 09 ROB-ME
Assess missing results within identified studies and missing entire studies for each synthesis. Compare registry/protocol and reports, document missing outcomes and likely direction. Funnel tests cannot replace this process. Use official signalling questions and judgement guidance.
## 10 ROB-MEN
Assess missing evidence in direct comparisons and propagation through network contributions, including small-study effects. Do not equate network consistency with absence of missing evidence. Use official tool; no automatic judgement.
## 11 Quantitative bias analysis
Define observed logRR=target logRR+b. Adjust by subtracting b; RR=.70 and multiplicative bias factor .80 gives .875. Probabilistic analysis draws bias parameters from justified distributions and propagates sampling uncertainty; assumptions and correlations matter.
## 12 E-value
For RR>=1, E=RR+sqrt(RR*(RR-1)); invert protective RR. RR=2 gives 3.414. CI closest to null also evaluated; if CI includes 1, E=1. Applies to unmeasured confounding under assumptions, not publication bias.
## 13 Influence
Leave-one-out, standardized residuals, Cook distance and DFBETAS assess sensitivity/influence. Large influence is not proof of error; exclude only on defensible grounds. Report full and restricted analyses.
## 14 Tipping point
For fixed-effect inverse variance W, pooled logRR m, hypothetical missing effects y with total weight M, new mean=(W*m+M*y)/(W+M). To reach target t, M=W*(t-m)/(y-t), when positive and finite. Example W=100,m=-.3,y=.2,t=0 gives M=150. This is hypothetical, not estimated missing evidence. Refit random effects in each scenario.
## 15 Multiverse
Prespecify defensible choices: eligibility, effect metric, tau estimator, CI method, missing data assumptions. Run all compatible specifications; do not select by p-value. Report specification curve and assumptions; analyses are dependent and not independent replications.
## 16 Lab
Run Rscript code/analysis.R and python code/selection.py from module root. Synthetic data only. R uses metafor REML, Egger, PET/PEESE, influence and specification grid. Python uses scipy optimization for fixed-q step selection likelihood and checks q=1 against ordinary normal ML likelihood. No real clinical inference.
## 17 Reporting
Report primary estimate, sensitivity estimates, assumptions, convergence, missing evidence judgement and implications for certainty. Do not call adjusted estimates true effects. GRADE publication bias judgement requires contextual evidence.
## 18 Exercises
Thirty questions and answers in separate files. Project: compare primary analysis with fixed-q selection, leave-one-out and tipping-point scenarios. Explain what would change a clinical conclusion.
