get_codes <- function(input_file) {
  raw <- scan(input_file, what = character())
  max_size <- length(raw)
  all_codes <- vector("list", max_size)

  for (i in 1:max_size) {
    all_codes[i] <- strsplit(raw[i], "")
  }
  return(all_codes)
}

calculate_cost <- function(code) {
  unique <- names(table(code))

  # If there is 1 unique elements cost is 1
  if (length(unique) == 1) {
    return(1)
  }

  # If there are 2 unique elements, at most, and one of them is "?", cost is 1
  if (length(unique) <= 2 & is.element("?", unique)) {
    return(1)
  }

  # No more shortcuts - now the hard way
  # We cut the sequence in chunks of equal lenght and keep comparing with the first
  # one, completting it or until we find an inconsistency.
  for (i in 2:length(code)) {
    num_chunks <- ceiling(length(code) / i)
    sequence <- code[1:i]
    valid <- TRUE

    for (j in 1:num_chunks) {
      chunk <- code[(1 + j * i):(i + j * i)]

      for (k in 1:i) {
        if (is.na(chunk[k])) {
          # Reach the end of the chunk
          break
        } else if (sequence[k] == "?" & chunk[k] != "?") {
          # New element found for the sequence
          sequence[k] <- chunk[k]
        } else if (
          sequence[k] != "?" & chunk[k] != "?" & sequence[k] != chunk[k]
        ) {
          # This sequence results in an inconsistency
          valid <- FALSE
          break
        }
      }

      if (!valid) {
        break
      }
    }

    if (valid) {
      return(length(sequence))
    }
  }

  # In some cases, the barcode might be the whole sequence
  # This point should not be reached, in theory
  return(length(code))
}