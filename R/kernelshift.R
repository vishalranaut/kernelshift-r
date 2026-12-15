.dist2 <- function(x) {
  norm <- rowSums(x^2)
  pmax(outer(norm, norm, "+") - 2 * tcrossprod(x), 0)
}

drift_test <- function(x, y, bandwidth = NULL, features = 0, permutations = 199) {
  stopifnot(is.matrix(x), is.matrix(y), is.numeric(x), is.numeric(y),
            ncol(x) > 0, ncol(x) == ncol(y), min(nrow(x), nrow(y)) >= 2,
            all(is.finite(x)), all(is.finite(y)), length(features) == 1, length(permutations) == 1)
  for (v in list(features, permutations)) stopifnot(is.finite(v), v >= 0, v == floor(v))
  pooled <- rbind(x, y)
  m <- nrow(x)
  n <- nrow(y)
  if (is.null(bandwidth)) {
    sample_id <- sample.int(m + n, min(m + n, 300))
    d <- as.numeric(dist(pooled[sample_id,, drop = FALSE]))
    bandwidth <- if (any(d > 0)) median(d[d > 0]) else 1
  }
  stopifnot(length(bandwidth) == 1, is.finite(bandwidth), bandwidth > 0)
  if (features == 0) {
    G <- exp(-.dist2(pooled) / (2 * bandwidth^2))
    diag(G) <- 0
    score <- function(a) {
      b <- setdiff(seq_len(m + n), a)
      sum(G[a, a]) / (m * (m - 1)) + sum(G[b, b]) / (n * (n - 1)) - 2 * sum(G[a, b]) / (m * n)
    }
  } else {
    W <- matrix(rnorm(ncol(x) * features, sd = 1 / bandwidth), ncol(x))
    phase <- runif(features, 0, 2 * pi)
    Z <- sqrt(2 / features) * cos(sweep(pooled %*% W, 2, phase, "+"))
    total <- colSums(Z)
    norms <- rowSums(Z^2)
    norm_sum <- sum(norms)
    score <- function(a) {
      left <- colSums(Z[a,, drop = FALSE])
      right <- total - left
      diag_a <- sum(norms[a])
      (sum(left^2) - diag_a) / (m * (m - 1)) +
        (sum(right^2) - norm_sum + diag_a) / (n * (n - 1)) - 2 * sum(left * right) / (m * n)
    }
  }
  observed <- score(seq_len(m))
  null <- vapply(seq_len(permutations), function(i) score(sample.int(m + n, m)), 0)
  # Resolve floating-point ties symmetrically under label permutation.
  tol <- 64 * .Machine$double.eps * max(1, abs(observed))
  p <- if (permutations) (1 + sum(null >= observed - tol)) / (permutations + 1) else NA_real_
  list(statistic = observed, p_value = p, null = null, bandwidth = bandwidth, features = features)
}
