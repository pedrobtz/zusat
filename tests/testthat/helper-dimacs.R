# Helpers for test-dimacs.R. Kept out of the test file so they exist whatever
# order shuffled tests run in.

write_lines_to_temp <- function(...) {
  path <- tempfile(fileext = ".cnf")
  writeLines(c(...), path)
  path
}
