# Task 2 write-up: incremental build timings & Delta history

Fill in after running `dbt build --select fct_trips --full-refresh` baseline followed by `dbt build --select fct_trips` incremental rerun against Databricks.

## First build (full / initial load with --full-refresh)

- **Wall-clock time:** 155.17 seconds (2m 35s)
- **Notes:** Installed missing `dbt_utils` dependency and updated source schema path

## Second build (incremental rerun)

- **Wall-clock time:** 141.41 seconds (2m 21s)

## Why was the second run faster?

Write two or three sentences in your own words (see the assignment for the concepts you must name):

The second run was faster because dbt utilized incremental materialization with the `is_incremental()` macro, fetching only new or updated records instead of reprocessing the entire dataset from scratch. Rather than executing a full `CREATE OR REPLACE TABLE` operation, Delta Lake executed an efficient `MERGE` operation to update and insert only the delta rows into the existing table.

## Delta Table History (DESCRIBE HISTORY)

Paste the output or summary of `DESCRIBE HISTORY hyf.dev_yourname.fct_trips` (showing `CREATE OR REPLACE TABLE` and `MERGE` operations) or reference a screenshot:

![alt text](image.png)
