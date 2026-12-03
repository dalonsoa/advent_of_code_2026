source("03/utils.r")

count_romboids <- function(trees, size) {
  found <- 0
  for (offset in 0:(size - 1)) {
    max_size <- length(trees) - size
    for (i in 1:max_size) {
      for (j in (1 + offset):(max_size + offset)) {
        planted <- (trees[[i]][[j]] == "#")
        planted <- planted & (trees[[i + offset]][[j + size - offset]] == "#")
        planted <- planted & (trees[[i + size - offset]][[j - offset]] == "#")
        planted <- planted &
          (trees[[i + size]][[j + size - 2 * offset]] == "#")
        if (planted) {
          found <- found + 1
        }
      }
    }
  }
  return(found)
}

trees <- get_trees("03/input.txt")
total_found <- 0
for (size in 1:(length(trees) - 1)) {
  total_found <- total_found + count_romboids(trees, size)
}
print(total_found)
