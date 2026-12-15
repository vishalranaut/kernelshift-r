library(kernelshift)
set.seed(2607)
destination <- commandArgs(trailingOnly = TRUE)
file <- if (length(destination)) destination[1] else "docs/example.png"
png(file, width = 1440, height = 720, res = 144, bg = "#FAFBF9")
ink <- "#152E43"
teal <- "#087D77"
rust <- "#C84B27"
gold <- "#E2B040"
muted <- "#536878"
fog <- "#DDE7E8"
par(family = "sans", fg = ink, col = ink, col.lab = muted, col.axis = muted,
    mar = c(4.1, 4.8, 4.8, 1.6), las = 1, mgp = c(2.7, .65, 0), tcl = 0)
heading <- function(title, subtitle) {
  mtext(title, side = 3, line = 2.58, adj = 0, cex = 1.32, font = 2, col = ink)
  mtext(subtitle, side = 3, line = 1.06, adj = 0, cex = .91, col = muted)
}
canvas <- function(x, y, xlab, ylab, ticks = TRUE) {
  plot(x, y, type = "n", axes = FALSE, xlab = "", ylab = "")
  abline(h = axTicks(2), col = fog)
  if (ticks) axis(1)
  axis(2)
  mtext(xlab, 1, line = 2.4, cex = .94, col = muted)
  mtext(ylab, 2, line = 3.3, cex = .94, col = muted, las = 0)
}

d <- seq(0, 1, .125)
runs <- 45
rates <- sapply(d, function(shift) {
  rowMeans(replicate(runs, {
    a <- matrix(rnorm(150), 50)
    b <- matrix(rnorm(150, shift), 50)
    vapply(c(0, 96), function(k) drift_test(a, b, 2, k, 39)$p_value <= .05, logical(1))
  }))
})
canvas(range(d), c(0, 1), "Shift in each feature", "Rejection fraction")
heading("How much drift is visible?", "45 paired trials per shift. Each trial uses 50 rows per batch and 39 label permutations.")
abline(h = .05, col = muted, lty = 3)
lines(d, rates[1,], type = "o", pch = 16, lwd = 2.2, col = teal)
lines(d, rates[2,], type = "o", pch = 2, lwd = 2, col = rust, lty = 2)
legend("bottomright", c("Exact kernel", "96 Fourier features"), lty = c(1, 2),
       col = c(teal, rust), lwd = 2, pch = c(16, 2), bty = "n", cex = .9)
invisible(dev.off())
