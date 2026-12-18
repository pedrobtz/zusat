# Helpers for test-controls.R. Kept out of the test file so they exist whatever
# order shuffled tests run in.

# A formula hard enough that a small conflict budget cannot finish it.
# Pigeonhole is resolution-hard, so the effort needed grows with the size and
# no amount of clever inprocessing avoids it -- which is exactly what makes it
# a reliable way to provoke a limit.
#
# 7-into-6 is chosen deliberately: unbounded it is decided in about 0.04s,
# but it still needs far more than one conflict, so a 1-conflict budget
# reliably yields "unknown". Larger instances work too and cost the suite
# real time -- 11-into-10 takes roughly 80 seconds to decide.
pigeonhole <- function(pigeons, holes) {
  v <- function(i, j) (i - 1L) * holes + j
  clauses <- lapply(seq_len(pigeons), function(i) {
    vapply(seq_len(holes), function(j) v(i, j), numeric(1))
  })
  for (j in seq_len(holes)) {
    for (pair in utils::combn(pigeons, 2L, simplify = FALSE)) {
      clauses <- c(clauses, list(c(-v(pair[1], j), -v(pair[2], j))))
    }
  }
  clauses
}
