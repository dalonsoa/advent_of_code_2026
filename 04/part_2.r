source("04/utils.r")


codes <- get_codes("04/input.txt")

total_code = c()
for (code in codes) {
  total_code <- c(total_code, code)
}
print(calculate_cost(total_code))
