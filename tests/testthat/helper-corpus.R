# Shared by test-corpus.R. Helpers live here, not in the test file, so they
# exist whatever order shuffled tests run in.

corpus_dir <- function() {
  system.file("extdata", "cadical", package = "zusat")
}

read_expectations <- function() {
  path <- file.path(corpus_dir(), "expected.tsv")
  if (!file.exists(path)) {
    return(NULL)
  }
  utils::read.delim(path, stringsAsFactors = FALSE)
}
