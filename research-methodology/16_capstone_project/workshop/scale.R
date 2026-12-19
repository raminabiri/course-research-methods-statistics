x <- read.csv("scale.csv")
stopifnot(identical(names(x), c("day","A1","A2","B1","B2")),
          nrow(x) > 0, !anyDuplicated(x$day),
          all(vapply(x, is.numeric, logical(1))), all(is.finite(as.matrix(x))))
a <- rowMeans(x[c("A1","A2")])
b <- rowMeans(x[c("B1","B2")])
print(data.frame(day=x$day, A=a, B=b, difference=a-b))
cat("days =", nrow(x), "mean_A_minus_B_g =", mean(a-b), "\n")
