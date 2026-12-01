# Copycat reproduction data

This directory contains data relating to the replication of Mitchell's (1993) experiments on the Copycat architecture with 29 analogy problems.

`original/original_copycat_results.json` contains the reference-data taken from Mitchell, M. (1993). *Analogy-Making as Perception: A Computer Model*. MIT Press. [https://doi.org/10.5555/152203](https://doi.org/10.5555/152203)

## Generated reproduction outputs

The replication script writes complete per-problem outputs in `replication/`:

- `reproduction_copycat_results.json` contains the summarized reproduction
  results.
- `reproduction_raw_results.csv` contains every run and its seed, answer,
  temperature, and codelets-run count.
- `reproduction_comparison.csv` contains all 29 per-problem comparison
  statistics.
For example:

```sh
cd models/copycat
COPYCAT_GOLD_DATA_PATH=/path/to/original_copycat_results.json \
  uv run python -m pytest tests/reproduction --basic
```

## Data format

Each problem has a stable string `id`, mirroring Mitchell's grouping of
problems into five targets and their variants.
Each `solutions` key is a reported answer string. Its value contains its
`frequency`, `temperature_mean`, and `temperature_standard_error`. `codelets`
contains the reported `mean` and `standard_error` for the problem.

Because the Python re-implementation uses floating point numbers between 0 and 1
to represent temperature, the original data's temperature values are divided by 100.
