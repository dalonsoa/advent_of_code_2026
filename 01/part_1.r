file <- "01/input.txt"
x <- scan(file, what = integer())
top <- as.integer(names(head(sort(table(x), decreasing = TRUE), 3)))
prod(top)