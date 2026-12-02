run_program <- function(prog, pat) {
  position <- 0
  last <- 1
  for (x in prog) {
    current <- match(x, pat)
    travel <- current - last
    if (travel <= 0) {
      travel <- travel + length(pat)
    }
    position <- position + travel
    last <- current
  }
  return(position)
}
