source("02/utils.r")

compact <- function(prog, pat) {
  x <- sort(table(prog))
  new_prog <- vector("list", length(prog))
  offset <- 0
  for (val in pat) {
    max <- x[val]
    if (is.na(max)) {
      next
    }
    for (i in 1:max) {
      new_prog[offset + i] <- val
    }
    offset <- offset + i
  }
  return(new_prog)
}


pattern <- strsplit("roygbv", "")[[1]]

# Longest travel is going to the same colour or the previous one
longest_travel <- strsplit("rvbgyo", "")[[1]]

test_program1 <- strsplit("rybryb", "")[[1]]
print("Test 1:")
compacted <- compact(test_program1, longest_travel)
print(run_program(compacted, pattern))

test_program2 <- strsplit("vrvbvg", "")[[1]]
print("Test 2:")
compacted <- compact(test_program2, longest_travel)
print(run_program(compacted, pattern))

test_program3 <- strsplit("groovyyoyo", "")[[1]]
print("Test 3:")
compacted <- compact(test_program3, longest_travel)
print(run_program(compacted, pattern))

test_program4 <- strsplit("roygbvroygbvroygbv", "")[[1]]
print("Test 4:")
compacted <- compact(test_program4, longest_travel)
print(run_program(compacted, pattern))

file <- "02/input.txt"
program <- strsplit(scan(file, what = character()), "")[[1]]
print("Solution part 2:")
compacted <- compact(program, longest_travel)
print(run_program(compacted, pattern))
