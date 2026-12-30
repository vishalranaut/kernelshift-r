#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")" && pwd)
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
cd "$build"
R CMD build "$root"
R CMD check --no-manual *.tar.gz
grep -q '^Status: OK' ./*.Rcheck/00check.log
mkdir lib
export R_LIBS_USER="$build/lib"
R CMD INSTALL --library="$R_LIBS_USER" *.tar.gz
Rscript --vanilla "$root/examples/demo.R"
Rscript --vanilla "$root/benchmarks/measure.R"
Rscript --vanilla "$root/examples/figure.R" "$build/chart.png"
# An error page or a text file can also have a nonzero size.
Rscript --vanilla -e 'stopifnot(identical(readBin("chart.png", "raw", 8L), as.raw(c(137,80,78,71,13,10,26,10))))'
