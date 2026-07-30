# Task 1: PySpark exploration

Add your Databricks notebook here.

**Filename:** `pyspark_exploration.ipynb` (or export as `pyspark_exploration.py` from Databricks).

**Must include:**

- A join from `hyf.nyc_yellow.raw_trips` to `hyf.nyc_yellow.raw_zones` to answer which pickup borough has the most trips.
- An aggregation of average `total_amount` per `payment_type`.
- Results displayed with `show()` on small aggregated DataFrames (not `collect()` on the raw table).
- Two or three sentences on when you would choose PySpark versus dbt SQL.

See the [Week 13 assignment](https://www.notion.so/hackyourfuture/Assignment-2af50f64ffc98112b371c42a3f469749) for full requirements.

**reference:**
from pyspark.sql import functions as F

trips = spark.read.table("hyf.nyc_yellow.raw_trips")
zones = spark.read.table("hyf.nyc_yellow.raw_zones")

**Question 1:**

borough_counts = (
    trips
    .join(zones, trips.pickup_location_id == zones.location_id)
    .groupBy("borough")
    .agg(F.count("*").alias("trip_count"))
    .orderBy(F.col("trip_count").desc())
)

borough_counts.show(1)

**Question 2:**
payment_avg = (
    trips
    .groupBy("payment_type")
    .agg(F.round(F.avg("total_amount"), 2).alias("avg_total_amount"))
    .orderBy("payment_type")
)

payment_avg.show()
