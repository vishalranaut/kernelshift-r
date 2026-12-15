# kernelshift-r

Compare independent batches with exact Gaussian kernels or randomized Fourier features.

A two-sample statistic subtracts diagonal self-pairs from within-batch kernel sums. Random permutation of pooled labels calibrates the same statistic under exchangeability.

![How much drift is visible?](docs/example.png)

## How do exact and approximate drift tests compare?

Across 30 paired trials with equal generating distributions, the exact test rejected 0 times and the feature test rejected once. Both rejected all 30 trials for a shift of 0.8 in each coordinate. This small trial count only illustrates calibration and power.

This result comes from the seeded synthetic benchmark on R 4.5.0. The chart uses a separate reproducible demonstration.

## Try it locally

Use R 4.2 or later with PNG graphics support. All computations use packages bundled with R. From the repository root, run the following commands.

```sh
R CMD INSTALL .
Rscript --vanilla examples/demo.R
Rscript --vanilla examples/figure.R
```

```r
library(kernelshift)
set.seed(7321)
before <- matrix(rnorm(200), ncol = 2)
after <- matrix(rnorm(200, 0.9), ncol = 2)
result <- drift_test(before, after, features = 128, permutations = 99)
result$p_value
```

The unbiased squared discrepancy, corrected upper-tail p-value, null draws, bandwidth and feature count. With zero permutations the p-value is missing.

## API

- `drift_test(x, y, bandwidth = NULL, features = 0, permutations = 199)`

See [implementation notes](docs/design.md) for assumptions, costs and limitations. The [reference manual source](man/drift_test.Rd) documents each argument.

## Verification evidence

Small direct Gram matrices check the exact statistic and its randomized approximation separately. Other cases cover constant batches, label swaps, zero calibration draws and invalid bandwidths. See [property tests](tests/properties.R).

## Reproduce the checks

```sh
bash verify.sh
```

The script builds the source archive, checks it in a temporary directory, runs the example, and executes the [benchmark](benchmarks/measure.R). Numerical checks live in [tests/invariants.R](tests/invariants.R). Timings depend on the R build, hardware and system load.

Licensed under [Apache 2.0](LICENSE).
