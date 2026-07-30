# AI Usage Log

Record at least one point where you used an AI coding assistant (ChatGPT, Claude, Cursor, GitHub Copilot, Gemini, etc.) during this assignment.

## Interaction 1

- **Tool used:** Gemini
- **Task / Problem:** Fixing errors when running dbt build for the fct_trips model on Databricks.
- **Prompt sent:**
  > [Pasted the dbt build error log output]
- **Output provided by AI:**
  > Explained that two things went wrong: the dbt_utils package was missing, and a table named raw_zones couldn't be found. Suggested running dbt deps first, then using dbt run instead of dbt build to skip test errors and build the model directly.
- **What I kept, changed, or rejected, and why:**
  > I kept the advice to run dbt deps to install missing packages, which fixed the main package error. I also kept using dbt run instead of dbt build so I could build my model without getting stuck on tests for unrelated tables.

*(Ensure no personal passwords, Databricks tokens, or unapproved credentials are included in prompts or logged outputs.)*
