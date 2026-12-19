set.seed(42)
png("07_sample_size_power/assets/figures/power_curve.png", width = 750, height = 480)
ns <- 5:200
plot(NA, xlim = range(ns), ylim = c(0, 1), xlab = "n per group", ylab = "Power",
     main = "Power of two-sample t-test (alpha = 0.05)")
for (d in c(.2, .5, .8)) lines(ns, power.t.test(n = ns, delta = d, sd = 1)$power, lwd = 2, lty = which(c(.2, .5, .8) == d))
abline(h = .8, col = "grey50", lty = 3)
legend("bottomright", c("d = 0.2 (small)", "d = 0.5 (medium)", "d = 0.8 (large)"), lty = 1:3, lwd = 2)
invisible(dev.off())
print(data.frame(ns,sapply(c(.2,.5,.8),function(d) power.t.test(n=ns,delta=d,sd=1)$power)))
