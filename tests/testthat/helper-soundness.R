# Helpers for test-soundness.R. Kept out of the test file so they exist whatever
# order shuffled tests run in.

# Every model of a small formula, by brute force, as sorted strings of 0/1.
brute_force_models <- function(n_vars, admitted) {
  grid <- as.matrix(expand.grid(rep(list(c(FALSE, TRUE)), n_vars)))
  keep <- apply(grid, 1, admitted)
  sort(apply(grid[keep, , drop = FALSE], 1, function(r) {
    paste(as.integer(r), collapse = "")
  }))
}

enumerated_models <- function(sols) {
  if (sat_n_solutions(sols) == 0L) {
    return(character())
  }
  sort(vapply(
    split(sols$value, sols$solution),
    function(v) {
      paste(as.integer(v), collapse = "")
    },
    character(1),
    USE.NAMES = FALSE
  ))
}
