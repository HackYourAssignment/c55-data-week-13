# Task 2 write-up: incremental build timings & Delta history

Fill in after running `dbt build --select fct_trips --full-refresh` baseline followed by `dbt build --select fct_trips` incremental rerun against Databricks.

## First build (full / initial load with --full-refresh)

- **Wall-clock time:**
13:19:59  1 of 4 START sql incremental model dev_hannahwn.fct_trips ...................... [RUN]
13:20:55  1 of 4 OK created sql incremental model dev_hannahwn.fct_trips ................. [OK in 55.89s]
- **Notes:** (optional: warehouse size, any errors you fixed)

## Second build (incremental rerun)

- **Wall-clock time:**
 1 of 4 START sql incremental model dev_hannahwn.fct_trips ...................... [RUN]
13:21:40  1 of 4 OK created sql incremental model dev_hannahwn.fct_trips ................. [OK in 9.84s]

## Why was the second run faster?

The first build builds from scratch thus taking more time. The second run using is_incremental() and so only new rows are read and updated


`___`

## Delta Table History (DESCRIBE HISTORY)

Paste the output or summary of `DESCRIBE HISTORY hyf.dev_yourname.fct_trips` (showing `CREATE OR REPLACE TABLE` and `MERGE` operations) or reference a screenshot:

`___`

 
