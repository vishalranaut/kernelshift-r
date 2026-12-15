library(kernelshift)
set.seed(7321)
before <- matrix(rnorm(200), ncol = 2)
after <- matrix(rnorm(200, 0.9), ncol = 2)
result <- drift_test(before, after, features = 128, permutations = 99)
result$p_value
