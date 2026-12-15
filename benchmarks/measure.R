library(kernelshift)
set.seed(4201)
# Paired synthetic trials report both null rejection and power.
for (delta in c(0, .8)) {
  elapsed <- system.time(rates <- replicate(30, {
    x <- matrix(rnorm(180), 60, 3)
    y <- matrix(rnorm(180, delta), 60, 3)
    vapply(c(0, 128), function(d) drift_test(x, y, 2, d, 49)$p_value <= .05, logical(1))
  }))
  print(c(shift = delta, seconds = unname(elapsed[3]), exact = mean(rates[1,]), features = mean(rates[2,])))
}
