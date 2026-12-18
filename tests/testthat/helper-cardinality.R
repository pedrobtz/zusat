# Helpers for test-cardinality.R. Kept out of the test file so they exist whatever
# order shuffled tests run in.

# Every assignment of n booleans whose true-count satisfies the predicate.
expected_assignments <- function(n, keep) {
  grid <- expand.grid(rep(list(c(FALSE, TRUE)), n), KEEP.OUT.ATTRS = FALSE)
  rows <- lapply(seq_len(nrow(grid)), function(i) {
    unlist(grid[i, ], use.names = FALSE)
  })
  Filter(function(a) keep(sum(a)), rows)
}

# Every assignment the encoded solver actually admits, projected onto 1:n.
admitted_assignments <- function(build, n) {
  s <- sat_solver()
  build(s)
  sols <- sat_solutions(s, vars = seq_len(n), limit = Inf)
  if (sat_n_solutions(sols) == 0L) {
    return(list())
  }
  lapply(split(sols, sols$solution), function(one) one$value)
}

as_key <- function(assignments) {
  # unname: split() names its groups, and those names would otherwise be
  # compared against the unnamed expected set and fail for the wrong reason
  sort(unname(vapply(
    assignments,
    function(a) {
      paste(as.integer(a), collapse = "")
    },
    character(1)
  )))
}

expect_encodes_exactly <- function(n, k, kind, encoding) {
  keep <- switch(
    kind,
    at_most = function(count) count <= k,
    at_least = function(count) count >= k,
    exactly = function(count) count == k
  )
  build <- switch(
    kind,
    at_most = function(s) sat_at_most(s, seq_len(n), k, encoding = encoding),
    at_least = function(s) sat_at_least(s, seq_len(n), k, encoding = encoding),
    exactly = function(s) sat_exactly(s, seq_len(n), k, encoding = encoding)
  )

  testthat::expect_equal(
    as_key(admitted_assignments(build, n)),
    as_key(expected_assignments(n, keep)),
    info = sprintf("%s %d of %d, encoding %s", kind, k, n, encoding)
  )
}
