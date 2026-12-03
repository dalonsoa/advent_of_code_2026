source("02/utils.r")

pattern <- strsplit("roygbv", "")[[1]]

test_program1 <- strsplit("obbvb", "")[[1]]
print("Test 1:")
print(run_program(test_program1, pattern))

test_program2 <- strsplit("roygbv", "")[[1]]
print("Test 2:")
print(run_program(test_program2, pattern))

test_program3 <- strsplit("vbgyor", "")[[1]]
print("Test 3:")
print(run_program(test_program3, pattern))

test_program4 <- strsplit("vvvvvv", "")[[1]]
print("Test 4:")
print(run_program(test_program4, pattern))

file <- "02/input.txt"
program <- strsplit(scan(file, what = character()), "")[[1]]
print("Solution part 1:")
print(run_program(program, pattern))
