# Library Circulation Database

WIA2001 Database group project, Assignment 2. This project implements the library circulation design in Oracle, covering branches, members, catalogue holdings, loans, fines, payments, and notifications.

## Start here

The repository currently contains the `BRANCH` table and one fictional branch. Start by getting this example to run in Oracle.

1. Open a SQL worksheet connected to your Oracle schema. Use the course environment if one is provided. Oracle FreeSQL is an option for practice.
2. Run [01_schema.sql](01_schema.sql) and then [02_sample_data.sql](02_sample_data.sql) in a fresh schema. If you have already run both scripts, go straight to the query below.
3. Check that the result includes branch `1`, `Main Library`, and type `Main`. Save the query and result as your first test record.

```sql
SELECT branch_id, branch_name, branch_type
FROM branch
ORDER BY branch_id;
```

## Build and test the database

- [ ] **Create the remaining tables.** Add primary keys, foreign keys, and constraints from the final ERD. Build parent tables before the tables that reference them.
  1. `BRANCH`, `BOOK`, `PATRON_GROUP`
  2. `HOLDING`, `MEMBER`, `CIRCULATION_RULE`
  3. `BOOK_ITEM`, then `LOAN`
  4. `FINE`, `NOTIFICATION`, then `PAYMENT`
- [ ] **Add sample data.** Create fictional branches, books, copies, members, loans, and payments. Add parent records before their dependent records.
- [ ] **Write and run SQL operations.** Include `CREATE`, `ALTER`, and `DROP` examples, plus `INSERT`, `UPDATE`, and `DELETE` examples for the project workflows. Use a disposable test table for the `DROP` demonstration.
- [ ] **Write report queries.** Start with a `JOIN` that returns book title, branch, and copy barcode. Then add an aggregate report, such as the number of overdue loans by branch, and a subquery, such as members who have an overdue loan.
- [ ] **Test normal and rejected operations.** Verify a successful checkout and return. Try opening a second loan for the same copy and paying more than the outstanding fine. Record the SQL, expected result, and actual result for each case.

## Divide the work

A suggested five-person split is catalogue and inventory, members and circulation rules, loans and returns, fines and notifications, and integration and reporting. Give each task an owner. If you are starting with inventory, add one book, one holding at a branch, and one barcoded copy. Your first deliverable is the book-title, branch, and barcode query with its test result.

Work on a separate branch for each change, then open a pull request for review. Keep the schema and sample data in the existing scripts. Add `03_queries.sql` for project queries and `04_tests.sql` for test cases when they are ready. Use fictional test records and keep database credentials in your own connection settings.

## Submit in Week 14

- [ ] **PDF report.** Combine the Assignment 1 design and Assignment 2 implementation. Include the SQL used for testing, the test results, and the challenges the group encountered. The brief specifies Arial 11, justified text, and all group members' names and matric numbers.
- [ ] **Recorded demonstration.** Show the working database in Oracle. Keep the video to 7 minutes or less. Show a few tables and up to four of your strongest SQL statements.
- [ ] **Group leader submission.** Submit the PDF report and video through SPECTRUM. Use `OCC(Your OCC number)-GroupNumber.pdf` for the report filename and submit the peer work evaluation form with the report.
