# Library Circulation Database

WIA2001 Database group project, Assignment 2. This repository contains the Oracle SQL scripts for a library circulation system covering branches, members, catalogue holdings, loans, fines, payments, and notifications.

## Run the starter scripts

1. Open a SQL worksheet connected to your Oracle schema.
2. Run `01_schema.sql` once in a schema where `BRANCH` does not yet exist.
3. Run `02_sample_data.sql` once, then run `SELECT branch_id, branch_name, branch_type FROM branch ORDER BY branch_id;`.
4. Confirm the result includes branch `1`, `Main Library`, with type `Main`.

The initial scripts cover `BRANCH` and one fictional branch. Add the remaining tables in foreign-key dependency order, then add reporting queries and record the expected and actual test results.

## Team workflow

Work on a separate branch for each change, then open a pull request for review. Use fictional test records and keep database credentials in your own connection settings.
