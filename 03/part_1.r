source("03/utils.r")

count_squares <- function(trees, size) {
  found <- 0
  max_size <- length(trees) - size
  for (i in 1:max_size) {
    for (j in 1:max_size) {
      planted <- (trees[[i]][[j]] == "#")
      planted <- planted & (trees[[i]][[j + size]] == "#")
      planted <- planted & (trees[[i + size]][[j]] == "#")
      planted <- planted & (trees[[i + size]][[j + size]] == "#")
      if (planted) {
        found <- found + 1
      }
    }
  }
  return(found)
}

trees <- get_trees("03/input.txt")
total_found <- 0
for (size in 1:(length(trees) - 1)) {
  total_found <- total_found + count_squares(trees, size)
}
print(total_found)
