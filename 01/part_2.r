file <- "01/input.txt"
x <- scan(file, what = "integer")
bottom <- rownames(tail(sort(table(x), decreasing = TRUE), 3))
as.integer(bottom[1]) * as.integer(bottom[2]) * as.integer(bottom[3])
