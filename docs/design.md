# Permutation Tests for Multivariate Distribution Drift

A two-sample statistic subtracts diagonal self-pairs from within-batch kernel sums. Random permutation of pooled labels calibrates the same statistic under exchangeability.

## Exact and approximate scores

The exact path stores a pooled Gram matrix. For the approximation, frequencies have independent Gaussian entries with standard deviation equal to the reciprocal bandwidth. A uniform phase and the square root of two divided by feature count normalize the cosine map. The sum of feature vectors and the sum of squared row norms suffice for each within-batch score.

The unbiased squared discrepancy can be negative. The upper-tail test includes the observed assignment in the count. Keep the bandwidth and feature draw fixed throughout calibration. The default bandwidth is the median positive distance among up to 300 randomly sampled pooled observations, falling back to one for constant samples.

Exact space grows quadratically in row count. Feature space is linear in rows times features. Independent row permutations are inappropriate for correlated streams and overlapping windows. Repeated monitoring requires a separate multiple-testing policy.
