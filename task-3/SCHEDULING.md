# Task 3 Write-up: Git-backed Job Scheduling

## Databricks Job Run URL

Paste the URL of your successful Job run from the Databricks UI address bar:

https://adb-7405619530719547.7.azuredatabricks.net/jobs/34361952891076/runs/436009695970757?o=7405619530719547

## Screenshots

Ensure the following screenshot files exist in `task-3/screenshots/`:

1. `job_config.png` — Showing the dbt task configuration with Git repository URL, branch `main`, path `task-2`, and warehouse `hyf-dbt-warehouse`. ![You can see the image from here](task-3\screenshots\job_config.png)
2. `job_run_success.png` — Showing a successful run log with a green checkmark and stdout execution output.
![You can see the image from here](task-3\screenshots\job_run_success.png)
3. `job_schedule_paused.png` — Showing the scheduled trigger set to **Paused**. ![You can see the image from here](c55-data-week-13\task-3\screenshots\job_schedule_paused.png)
## Orchestration Comparison

### When would you choose Databricks Jobs versus Apache Airflow for pipeline orchestration?

Write two to three sentences comparing Databricks Jobs and Apache Airflow in your own words:
I choose Databricks Jobs if all my tasks run entirely within Databricks and I want a simple, ready-to-use tool without managing extra setup.

I choose Apache Airflow if I need to orchestrate complex workflows that connect multiple different systems and tools outside of Databricks.

