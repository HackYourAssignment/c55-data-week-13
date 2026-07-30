# Task 2 write-up: incremental build timings & Delta history

Fill in after running `dbt build --select fct_trips --full-refresh` baseline followed by `dbt build --select fct_trips` incremental rerun against Databricks.

## First build (full / initial load with --full-refresh)

- **Wall-clock time: 13:51**
94.80s
- **Notes:** (optional: warehouse size, any errors you fixed)

## Second build (incremental rerun)

- **Wall-clock time:13:53**
81.36s
   
## Why was the second run faster?

Write two or three sentences in your own words (see the assignment for the concepts you must name): is_incremental() speeds up the process because if the table exists it wont rebuild the entire table from scratch and if its true {{this}} filter starts to work and check if there is new inserts to be modified or added
`___`

## Delta Table History (DESCRIBE HISTORY)

Paste the output or summary of `DESCRIBE HISTORY hyf.dev_yourname.fct_trips` (showing `CREATE OR REPLACE TABLE` and `MERGE` operations) or reference a screenshot:
![Alt Text](describe.png)
version,timestamp,userId,userName,operation,operationParameters,job,notebook,queryHistoryStatementId,clusterId,readVersion,isolationLevel,isBlindAppend,operationMetrics,userMetadata,engineInfo
4,2026-07-30T11:53:06.000Z,142272964130057,baderalmsaddy@gmail.com,MERGE,"{""predicate"":""[\""(trip_id#28336 <=> trip_id#28476)\""]"",""clusterBy"":""[]"",""matchedPredicates"":""[{\""actionType\"":\""update\""}]"",""statsOnLoad"":""false"",""notMatchedBySourcePredicates"":""[]"",""notMatchedPredicates"":""[{\""actionType\"":\""insert\""}]""}",null,null,01f18c0d-0da2-1778-887c-ca46c7e0c62d,null,3,WriteSerializable,false,"{""numTargetRowsCopied"":""0"",""numTargetRowsDeleted"":""0"",""numTargetBytesRemoved"":""0"",""numTargetDeletionVectorsAdded"":""0"",""numTargetRowsMatchedUpdated"":""0"",""numTargetRowsMatchedDeleted"":""0"",""numTargetRowsUpdated"":""0"",""numTargetChangeFilesAdded"":""0"",""numTargetRowsNotMatchedBySourceDeleted"":""0"",""rewriteTimeMs"":""3702"",""numTargetFilesAdded"":""0"",""numTargetBytesAdded"":""0"",""executionTimeMs"":""74496"",""materializeSourceTimeMs"":""70033"",""numTargetRowsInserted"":""0"",""numTargetDeletionVectorsUpdated"":""0"",""scanTimeMs"":""728"",""numOutputRows"":""0"",""numTargetDeletionVectorsRemoved"":""0"",""numTargetRowsNotMatchedBySourceUpdated"":""0"",""numSourceRows"":""0"",""numTargetFilesRemoved"":""0""}",null,Databricks-Runtime/18.x-aarch64-photon-scala2.13
3,2026-07-30T11:51:16.000Z,142272964130057,baderalmsaddy@gmail.com,CREATE OR REPLACE TABLE AS SELECT,"{""partitionBy"":""[]"",""clusterBy"":""[]"",""description"":null,""isManaged"":""true"",""properties"":""{\""delta.checkpoint.writeStatsAsJson\"":\""false\"",\""delta.checkpoint.writeStatsAsStruct\"":\""true\"",\""delta.parquet.compression.codec\"":\""zstd\"",\""delta.enableDeletionVectors\"":\""true\""}"",""statsOnLoad"":""true""}",null,null,01f18c0c-c1be-1515-b30a-1fb61ac6307f,null,2,WriteSerializable,false,"{""numFiles"":""64"",""numRemovedFiles"":""65"",""numRemovedBytes"":""5159027812"",""numDeletionVectorsRemoved"":""0"",""numOutputRows"":""124241246"",""numOutputBytes"":""5160528189""}",null,Databricks-Runtime/18.x-aarch64-photon-scala2.13
2,2026-07-30T11:45:23.000Z,142272964130057,baderalmsaddy@gmail.com,MERGE,"{""predicate"":""[\""(trip_id#24719 <=> trip_id#24859)\""]"",""clusterBy"":""[]"",""matchedPredicates"":""[{\""actionType\"":\""update\""}]"",""statsOnLoad"":""false"",""notMatchedBySourcePredicates"":""[]"",""notMatchedPredicates"":""[{\""actionType\"":\""insert\""}]""}",null,null,01f18c0b-f890-1e66-aa1d-5f2c56335061,null,1,WriteSerializable,false,"{""numTargetRowsCopied"":""0"",""numTargetRowsDeleted"":""0"",""numTargetBytesRemoved"":""0"",""numTargetDeletionVectorsAdded"":""0"",""numTargetRowsMatchedUpdated"":""0"",""numTargetRowsMatchedDeleted"":""0"",""numTargetRowsUpdated"":""0"",""numTargetChangeFilesAdded"":""0"",""numTargetRowsNotMatchedBySourceDeleted"":""0"",""rewriteTimeMs"":""1982"",""numTargetFilesAdded"":""0"",""numTargetBytesAdded"":""0"",""executionTimeMs"":""75613"",""materializeSourceTimeMs"":""72818"",""numTargetRowsInserted"":""0"",""numTargetDeletionVectorsUpdated"":""0"",""scanTimeMs"":""790"",""numOutputRows"":""0"",""numTargetDeletionVectorsRemoved"":""0"",""numTargetRowsNotMatchedBySourceUpdated"":""0"",""numSourceRows"":""0"",""numTargetFilesRemoved"":""0""}",null,Databricks-Runtime/18.x-aarch64-photon-scala2.13
1,2026-07-30T11:41:45.000Z,142272964130057,baderalmsaddy@gmail.com,MERGE,"{""predicate"":""[\""(trip_id#22154 <=> trip_id#22294)\""]"",""clusterBy"":""[]"",""matchedPredicates"":""[{\""actionType\"":\""update\""}]"",""statsOnLoad"":""false"",""notMatchedBySourcePredicates"":""[]"",""notMatchedPredicates"":""[{\""actionType\"":\""insert\""}]""}",null,null,01f18c0b-7800-1e38-bc8d-2bd108a77adb,null,0,WriteSerializable,false,"{""numTargetRowsCopied"":""0"",""numTargetRowsDeleted"":""0"",""numTargetBytesRemoved"":""0"",""numTargetDeletionVectorsAdded"":""0"",""numTargetRowsMatchedUpdated"":""0"",""numTargetRowsMatchedDeleted"":""0"",""numTargetRowsUpdated"":""0"",""numTargetChangeFilesAdded"":""0"",""numTargetRowsNotMatchedBySourceDeleted"":""0"",""rewriteTimeMs"":""2856"",""numTargetFilesAdded"":""0"",""numTargetBytesAdded"":""0"",""executionTimeMs"":""73312"",""materializeSourceTimeMs"":""69355"",""numTargetRowsInserted"":""0"",""numTargetDeletionVectorsUpdated"":""0"",""scanTimeMs"":""1072"",""numOutputRows"":""0"",""numTargetDeletionVectorsRemoved"":""0"",""numTargetRowsNotMatchedBySourceUpdated"":""0"",""numSourceRows"":""0"",""numTargetFilesRemoved"":""0""}",null,Databricks-Runtime/18.x-aarch64-photon-scala2.13
0,2026-07-30T11:38:34.000Z,142272964130057,baderalmsaddy@gmail.com,CREATE OR REPLACE TABLE AS SELECT,"{""partitionBy"":""[]"",""clusterBy"":""[]"",""description"":null,""isManaged"":""true"",""properties"":""{\""delta.checkpoint.writeStatsAsJson\"":\""false\"",\""delta.checkpoint.writeStatsAsStruct\"":\""true\"",\""delta.parquet.compression.codec\"":\""zstd\"",\""delta.enableDeletionVectors\"":\""true\""}"",""statsOnLoad"":""true""}",null,null,01f18c0a-f72d-1a36-a628-ffc3ee779511,null,null,WriteSerializable,false,"{""numFiles"":""65"",""numRemovedFiles"":""0"",""numRemovedBytes"":""0"",""numDeletionVectorsRemoved"":""0"",""numOutputRows"":""124241246"",""numOutputBytes"":""5159027812""}",null,Databricks-Runtime/18.x-aarch64-photon-scala2.13


`___`
