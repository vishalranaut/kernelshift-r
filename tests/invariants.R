library(kernelshift)
set.seed(721)
x <- matrix(c(-1, 0, 1), ncol = 1)
y <- matrix(c(2, 3, 4, 5), ncol = 1)
k <- function(a, b) exp(-(a - b)^2 / 2)
cross <- function(a, b) mean(outer(as.numeric(a), as.numeric(b), k))
within_mean <- function(a) {
  g <- outer(as.numeric(a), as.numeric(a), k)
  mean(g[row(g) != col(g)])
}
ref <- within_mean(x) + within_mean(y) - 2 * cross(x, y)
ans <- drift_test(x, y, 1, permutations = 0)
stopifnot(abs(ans$statistic - ref) < 1e-10, is.na(ans$p_value),
          abs(drift_test(x, y, 1, features = 20000, permutations = 0)$statistic - ref) < .03)
x <- matrix(0, 10, 1)
stopifnot(drift_test(x, x, permutations = 25)$p_value == 1,
          drift_test(x, x, features = 32, permutations = 25)$p_value == 1,
          drift_test(x, x + 8, 1, permutations = 99)$p_value <= .05,
          inherits(try(drift_test(x, x, -2), silent = TRUE), "try-error"))

flat <- matrix(3, 7, 2)
tied <- drift_test(flat[1:2, ], flat[3:7, ], bandwidth = 1, permutations = 19)
stopifnot(tied$p_value == 1, abs(tied$statistic) < 1e-12,
          length(tied$null) == 19, all(abs(tied$null) < 1e-12))
