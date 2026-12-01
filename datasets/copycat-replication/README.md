# Copycat replication data

This directory contains data relating to the replication of Mitchell's (1993) experiments on the Copycat architecture with 29 analogy problems.

`original/original_copycat_results.json` contains the reference-data taken from Mitchell, M. (1993). *Analogy-Making as Perception: A Computer Model*. MIT Press. [https://doi.org/10.5555/152203](https://doi.org/10.5555/152203)

## Generated replication outputs

The replication scripts save their outputs in `replication/`.

- `replication_copycat_results.json` contains the summarized replication
  results.
- `replication_raw_results.csv` contains every run and its seed, answer,
  temperature, and codelets-run count.
- `replication_comparison.csv` contains all 29 per-problem comparison
  statistics.
- `replication_tv_monte_carlo_baseline.csv` contains simulated reference ranges
  for the answer-distribution comparisons.

The basic replication test reads the bundled original dataset.

```sh
cd models/copycat
uv run python -m pytest tests/replication --basic
```

## Additional outputs

Additional outputs contain the results of more detailed analysis:

- `coderack-removal` contains the results from comparing the re-implementation which uses a bug-fix for the removal of codelets from a full coderack with a version that matches the original implementation more closely.
- `quantization` contains the results from comparing the more faithful version of the model which uses 2 decimal place numbers with one that uses full precision floating-point numbers for temperature and other structure attributes
- `snags` contains the results from regression analysis on snag counts and codelets run.

## Data format

Each problem has a stable string `id`, mirroring Mitchell's grouping of
problems into five targets and their variants.
Each `solutions` key is a reported answer string. Its value contains its
`frequency`, `temperature_mean`, and `temperature_standard_error`. `codelets`
contains the reported `mean` and `standard_error` for the problem.

Because the Python re-implementation uses floating point numbers between 0 and 1
to represent temperature, the original data's temperature values are divided by 100.
