\name{drift_test}
\alias{drift_test}
\title{Permutation Tests for Multivariate Distribution Drift}
\description{Compare independent batches with exact Gaussian kernels or randomized Fourier features.}
\usage{
drift_test(x, y, bandwidth = NULL, features = 0, permutations = 199)
}
\arguments{
  \item{x,y}{Finite matrices of independent observations with matching feature columns and at least two rows each.}
  \item{bandwidth}{Positive Gaussian bandwidth. NULL selects a pooled median.}
  \item{features}{Zero for exact evaluation or a positive integer number of Fourier coordinates.}
  \item{permutations}{Nonnegative integer number of random label permutations.}
}
\value{The unbiased squared discrepancy, corrected upper-tail p-value, null draws, bandwidth and feature count. With zero permutations the p-value is missing.}
\details{A two-sample statistic subtracts diagonal self-pairs from within-batch kernel sums. Random permutation of pooled labels calibrates the same statistic under exchangeability.}
\examples{
set.seed(7321)
before <- matrix(rnorm(200), ncol = 2)
after <- matrix(rnorm(200, 0.9), ncol = 2)
result <- drift_test(before, after, features = 128, permutations = 99)
result$p_value
}
