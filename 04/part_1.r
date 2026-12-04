source("04/utils.r")

codes <- get_codes("04/input.txt")
total <- 0
for (code in codes) {
  cost <- calculate_cost(code)
  total <- total + cost
}
print(total)
