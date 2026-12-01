file <- "01/input.txt"
x <- scan(file, what = "integer")
top <- rownames(head(sort(table(x), decreasing = TRUE), 3))
as.integer(top[1]) * as.integer(top[2]) * as.integer(top[3])
