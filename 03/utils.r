get_trees <- function(input_file) {
  forest <- scan(input_file, what = character())
  max_size <- length(forest)
  trees <- vector("list", max_size)

  for (i in 1:max_size) {
    trees[i] <- strsplit(forest[i], "")
  }
  return(trees)
}