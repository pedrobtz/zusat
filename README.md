# zusat

**zusat has moved into [zusmt](https://github.com/pedrobtz/zusmt).**
Since 30 December 2026, zusmt solves both SMT and Boolean satisfiability
problems. The `sat_*` functions, `read_dimacs()` and `write_dimacs()` are
unchanged, with the same bundled CaDiCaL. Their classes are now
`zusmt_sat_solver`, `zusmt_sat_solution` and `zusmt_sat_solutions`.
Install zusmt from r-universe:

```r
install.packages("zusmt", repos = c("https://pedrobtz.r-universe.dev", getOption("repos")))
```

This repository is archived and keeps the history up to the move. Issues
are in [zusmt](https://github.com/pedrobtz/zusmt/issues?q=label%3Afrom%3Azusat).
