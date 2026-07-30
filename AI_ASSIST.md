# AI Usage Log

Record at least one point where you used an AI coding assistant (ChatGPT, Claude, Cursor, GitHub Copilot, Gemini, etc.) during this assignment.

## Interaction 1

- **Tool used:** (gemeni flash-lite)
- **Task / Problem:** debugging dbt connection profile
- **Prompt sent:**
  > ERROR:databricks.sql.backend.thrift_backend:ThriftBackend.attempt_request: Exception: 

10:19:34  Databricks adapter: Connection(session-id=Unknown) - Exception while trying to create connection: Error during request to server. 

Error properties: attempt=1/30, bounded-retry-delay=None, elapsed-seconds=0.07423233985900879/900.0, error-message=, http-code=404, method=OpenSession, no-retry-reason=non-retryable error, original-exception=, query-id=None, session-id=None

10:19:34    Connection test: [ERROR]


10:19:34  1 check failed:

10:19:34  dbt was unable to connect to the specified database.

The database returned the following error:


  >Database Error

  Database Error

    Error during request to server.  
- **Output provided by AI:**
  > An HTTP 404 (OpenSession not found) error during a dbt debug connection test means that the Databricks SQL driver successfully reached your server hostname, but the specific HTTP Path (http_path) pointing to your SQL Warehouse or cluster is invalid, mistyped, or pointing to a resource that no longer exists.How to Fix ItCheck your profiles.yml file (usually located in ~/.dbt/profiles.yml) and inspect the host and http_path settings.  1. Check for Common Syntax Errors in profiles.ymlNo https:// in the host: The host field should just be the domain name.❌ Incorrect: host: [https://adb-123456789.12.azuredatabricks.net](https://adb-123456789.12.azuredatabricks.net)✔️ Correct: host: adb-123456789.12.azuredatabricks.netMissing Leading Slash (/) in HTTP Path: The http_path must always begin with a forward slash.  ❌ Incorrect: http_path: sql/protocolv1/o/...✔️ Correct: http_path: /sql/protocolv1/o/...2. Re-copy the HTTP Path from DatabricksIt is very easy to accidentally miss a character or copy an old cluster path that has been terminated.Log into your Databricks Workspace.Go to SQL Warehouses and click on the warehouse you want to use.Go to the Connection Details tab.  Copy the HTTP Path fresh and paste it directly into your profiles.yml.3. Verify the SQL Warehouse is RunningIf the SQL Warehouse is currently Stopped, the connection will fail. Make sure the warehouse status is running/started in the Databricks UI before executing dbt debug.
- **What I kept, changed, or rejected, and why:**
  > after some back and forth it was a naming mistake inside the sql schema not the actual env schema changed it and everything worked

*(Ensure no personal passwords, Databricks tokens, or unapproved credentials are included in prompts or logged outputs.)*
