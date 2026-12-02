file <- "01/input.txt"
x <- scan(file, what = integer())
bottom <- as.integer(names(tail(sort(table(x), decreasing = TRUE), 3)))
prod(bottom)
