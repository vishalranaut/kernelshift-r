library(kernelshift)
set.seed(110)

# Compare the feature statistic with an explicit small Gram matrix.
a <- matrix(rnorm(8), 4)
b <- matrix(rnorm(10), 5)
set.seed(902)
fit <- drift_test(a, b, bandwidth = 2, features = 17, permutations = 0)
set.seed(902)
w <- matrix(rnorm(34, sd = .5), 2)
z <- sqrt(2 / 17) * cos(sweep(rbind(a, b) %*% w, 2, runif(17, 0, 2 * pi), "+"))
G <- tcrossprod(z)
diag(G) <- 0
u <- sum(G[1:4, 1:4]) / 12 + sum(G[5:9, 5:9]) / 20 - 2 * mean(G[1:4, 5:9])
stopifnot(abs(fit$statistic - u) < 1e-12)
s <- drift_test(a, b, 2, permutations = 0)
t <- drift_test(b, a, 2, permutations = 0)
stopifnot(abs(s$statistic - t$statistic) < 1e-12)
