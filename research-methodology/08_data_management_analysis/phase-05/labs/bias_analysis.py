"""Phase 05: deterministic quantitative bias analysis."""
import math

def probability(x):
    if not math.isfinite(x) or not 0 <= x <= 1:
        raise ValueError("Probability must be finite and in [0,1]")
    return x

def corrected_prevalence(observed, sensitivity, specificity):
    p, se, sp = map(probability, (observed, sensitivity, specificity))
    d = se + sp - 1
    if d <= 0:
        raise ValueError("Test must have positive Youden index")
    return probability((p + sp - 1) / d)

def evalue(rr):
    if not math.isfinite(rr) or rr <= 0:
        raise ValueError("RR must be positive and finite")
    r = max(rr, 1 / rr)
    return r + math.sqrt(r * (r - 1))

def selection_adjusted_or(observed_or, s11, s10, s01, s00):
    if not math.isfinite(observed_or) or observed_or <= 0:
        raise ValueError("OR must be positive and finite")
    a,b,c,d = map(probability, (s11,s10,s01,s00))
    if min(a,b,c,d) == 0:
        raise ValueError("Positive selection probabilities required")
    return observed_or / (a*d/(b*c))

if __name__ == "__main__":
    print("Corrected prevalence:", corrected_prevalence(.30,.85,.95))
    print("E-value:", evalue(2))
    print("Selection-adjusted OR:", selection_adjusted_or(3.75,.9,.4,.6,.5))
