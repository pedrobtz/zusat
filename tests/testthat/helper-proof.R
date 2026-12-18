# Helpers for test-proof.R. Kept out of the test file so they exist whatever
# order shuffled tests run in.

drat_trim <- function() {
  found <- Sys.which("drat-trim")
  if (nzchar(found)) found else NULL
}
