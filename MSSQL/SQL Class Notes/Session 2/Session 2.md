## 31/01/2026

To Check SSMS Version: `select @@version`

---

## How Does MS SQL Work?

#### **Client-Server Architecture** — Multiple clients send requests to the SQL Server, which processes and returns results.

#### Steps in Query Execution:

- **Step 1**: If we write a query using SQL (via SSMS) like `SELECT * FROM Table_Name`, the server parses it and generates an execution plan.
- **Step 2**: The query parser validates syntax and semantics, builds a parse (syntax) tree by breaking down the query into its components, such as clauses, expressions, and operators; and the optimizer uses it to create an execution plan detailing operation order, index usage, and estimated costs for efficient execution. `The parser tree is like a blueprint of the query's execution process where it represents the syntactically structured version of the query.`
- **Step 3**: Algebrizer takes the parsed query and transforms it into a logical query plan, which is an abstract representation of the operations needed to execute the query. The algebrizer optimizes the logical plan by applying algebraic transformations to improve efficiency, such as reordering joins or simplifying expressions. `The algebrizer converts the blueprint into logical steps that can be optimized further.` And query process tree is there to organise these steps for the execution process. `The query process tree is like a roadmap or flowchart that shows the sequence of operations needed to execute the query.`
- **Step 4**: Query Optimizer generates multiple execution plans based on the parsed query and selects the cheapest/fastest plan to execute and that plan is called the query execution plan. So, whenever we run similar query such as `Select * from Employee` like `SELECT * FROM Table_Name`, the server can reuse the cached execution plan if it exists, which speeds up query execution by avoiding the need to re-parse and re-optimize the query. `This is like having a pre-planned route for a frequently traveled destination, allowing for quicker navigation.`
- **Step 5**: Query Execution Plan: It is going to run the query based on the execution plan and fetch the data from the horizon memory like the disk or where the data is saved (database) and return the results to the client. `The execution plan is like a set of instructions that the SQL Server follows to retrieve the requested data efficiently and it acts as road tracker or map.`

![1784393175594](image/Session2/1784393175594.png)

## What is a Query Optimizer?

A **query optimizer** is a component of a DBMS that automatically determines the most **efficient way to execute a SQL query** by analyzing multiple execution strategies and selecting the best one.

#### How It Works (General):

1. **Parses** your SQL query
2. **Generates** multiple possible execution plans
3. **Estimates the cost** of each plan (based on I/O, CPU, memory)
4. **Selects the cheapest/fastest** plan to execute

#### Key Concepts:

| Concept                  | Description                                                                                                   |
| ------------------------ | ------------------------------------------------------------------------------------------------------------- |
| **Execution Plan** | Step-by-step strategy to fetch data; view with`EXPLAIN` (MySQL/PostgreSQL) or execution plan tools (MS SQL) |
| **Indexes**        | Optimizer relies on these to speed up lookups                                                                 |
| **Statistics**     | Table stats (row counts, data distribution) help estimate costs                                               |
| **Join Order**     | Determines the best sequence to join multiple tables                                                          |

#### MS SQL Server Specifics:

- **Cost-Based Optimizer**: Uses statistics and heuristics to choose the best plan
- **Execution Plan Cache**: Stores/reuses plans to avoid recompilation
- **Query Store** (SQL Server 2016+): Tracks performance over time; force good plans
- **Hints**: `WITH (NOLOCK)`, `OPTION (RECOMPILE)` — influence optimizer (use sparingly!)

#### View Execution Plans in MS SQL (SSMS):

- **Estimated Plan**: Ctrl+L (before running)
- **Actual Plan**: Ctrl+M (after running — shows real metrics)

#### Universal Optimization Tips:

- Use **indexes** on frequently filtered/joined columns
- **Avoid `SELECT *`** — fetch only needed columns
- **Avoid functions on indexed columns** in `WHERE` clauses
- **Keep statistics updated** (`UPDATE STATISTICS` in MS SQL)
- Watch for **Key Lookups** — often indicate missing covering indexes
- Use **`SET STATISTICS IO ON`** to monitor logical reads

#### Example Query:

```sql
-- MS SQL: View execution plan
SET STATISTICS IO ON;
SELECT FirstName, LastName
FROM Employees
WHERE Department = 'Engineering';
```

```sql
-- MySQL/PostgreSQL: View execution plan
EXPLAIN SELECT * FROM employees WHERE department = 'Sales';
```

> **Pro Tip**: Use **Database Engine Tuning Advisor (DTA)** for automated index recommendations.

---

## Microsoft SQL Server (MS SQL)

It is a relational database management system (RDBMS) that allows users to store, manage, and retrieve data efficiently. Understanding how it works involves several key components and concepts, including database architecture, SQL (Structured Query Language), and indexing, which significantly enhances performance.

1. Database Architecture:
   SQL Server operates on a client-server architecture. In this setup, multiple client systems can simultaneously send requests to the database server, which processes these requests and returns the results. This architecture allows for efficient data management and concurrent access, catering to the needs of various users.
2. Structured Query Language (SQL):
   SQL is the standard language used to interact with the database. It allows users to execute various operations such as selecting, inserting, updating, and deleting data. For instance, a simple SQL query might look like this:

```sql
SELECT * FROM Employee WHERE EmployeeID = 5;
```

This query fetches data from the Employee table where the EmployeeID equals 5. The performance of such queries is critical, which leads us to the importance of indexing.

3. Indexing:
   Indexes in SQL Server are similar to an index page in a book, serving as a roadmap that helps the database locate data quickly without scanning each record. Having an index allows SQL Server to find specific rows much faster, akin to referencing an index page rather than flipping through each page of a book.

- Performance Improvement: When a query is executed, the majority of the time is spent locating the necessary data rows. When indexes are used, SQL Server can quickly access the indexed data, thus reducing the time taken for data retrieval, updating, or deleting operations.
- Types of Indexes: SQL Server supports various indexing techniques, such as clustered and non-clustered indexes, which can be strategically implemented depending on the data access patterns.

4. Practical Implementation:
   To practically see how SQL Server works, users can employ SQL Server Management Studio (SSMS), which facilitates the connection to databases and execution of SQL commands.
5. Practice Questions and Assignments: To reinforce the concepts learned, practice questions might include:

- Explain the difference between clustered and non-clustered indexes.
- Write an SQL query to create an index on the Employee table.
- Discuss how indexes affect the performance of SELECT vs. INSERT queries.

6. Visual Analysis:
   Visual aids can further enhance understanding of indexing and query performance. For instance, the graphical representation of index structures can be referenced in the accompanying slides.

Conclusion:
In summary, MS SQL Server works by providing a robust environment for managing databases through efficient data retrieval mechanisms, particularly via indexing. By understanding the architecture, the role of SQL, and the importance of indexes, users can effectively leverage SQL Server for their data management needs.

## Parts of database structures:

- **Tables**: Store data in rows and columns.
- **Columns (Fields)**: Define the type of data (e.g., `VARCHAR`, `INT`).
- **Rows (Records)**: Individual entries in a table.
- **Primary Key**: Uniquely identifies each row.
- **Foreign Key**: Links tables together via relationships.
- **Indexes**: Improve query performance.
- **Views**: Virtual tables based on SQL queries.
- **Stored Procedures & Functions**: Reusable SQL code blocks.

---

## SQL Commands

- **DDL (Data Definition Language)** commands: `CREATE`, `ALTER`, `DROP` — used to define and modify database structures.
- **DML (Data Manipulation Language)** commands: `INSERT`, `UPDATE`, `DELETE` — used to manipulate data in tables.
- **DQL (Data Query Language)** commands: `SELECT`, `FROM`, `WHERE`, `JOIN` — used to retrieve data from a database.
- **DCL (Data Control Language)** commands: `GRANT`, `REVOKE` — used to control access rights and permissions.
- **TCL (Transaction Control Language)** commands: `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK` — used to manage transactions.

**Note**: In SQL, **DCL (Data Control Language)** commands like `GRANT` and `REVOKE` are typically handled by **database administrators (DBAs)** or users with sufficient privileges — not regular query performers. These commands control access rights and permissions, so they require elevated authority to execute.

---

## Here’s a quick breakdown of language categories:

### **Procedural vs. Non-Procedural**

- **Procedural**: You define _how_ to do something step-by-step (e.g., C, Pascal, COBOL).
- **Non-Procedural**: You define _what_ you want, not how (e.g., SQL, Prolog).

### **Syntactical**

- Refers to the _grammar rules_ of a language — how statements must be structured to be valid. All programming languages have syntax.

### **Scripting vs. Compiled**

- **Scripting (Interpreted)**: Code is executed line-by-line by an interpreter at runtime (e.g., Python, JavaScript, Bash). No separate compile step.
- **Compiled**: Code is translated into machine code _before_ execution (e.g., C++, Java — though Java is compiled to bytecode, then interpreted by JVM).

> 💡 **Note**: “Interpreted” and “compiled” refer to execution model, not language design. Some languages (like Java) can be both interpreted _and_ compiled to bytecode.

---

## SQL is a Non-Procedural, Syntactical, and Interpreted Language:

- It allows you to specify _what_ data you want without needing to define _how_ to retrieve it. SQL statements are structured according to specific syntax rules, and they are executed by the database engine at runtime without a separate compilation step. This makes SQL a powerful tool for managing and querying relational databases efficiently.
- For example, when you write a SQL query like `SELECT * FROM Employees WHERE Department = 'Sales';`, you are simply stating _what_ data you want (all employees in the Sales department) without needing to specify the procedural steps to retrieve that data. The database engine handles the execution of the query based on its internal optimizations and indexing strategies.

## **P-SQL** usually stands for **Procedural SQL**

> It’s Oracle’s proprietary extension to SQL that adds procedural features like loops, conditions, and variables.
> It’s used to write **stored procedures, functions, and triggers** in Oracle databases.

> 💡 Think of it as SQL + programming logic — similar to T-SQL in Microsoft SQL Server.

Example:

```sql
BEGIN
  DBMS_OUTPUT.PUT_LINE('Hello from P-SQL!');
END;
```

## **T-SQL** stands for **Transact-SQL**

> It’s Microsoft’s and Sybase’s proprietary extension to SQL, used primarily in **Microsoft SQL Server** and **Azure SQL Database**.
> It adds **procedural programming** features to standard SQL, such as:

- Variables, loops, conditionals (`IF`, `WHILE`)
- Error handling (`TRY...CATCH`)
- Stored procedures, functions, triggers

> 💡 Think of T-SQL as SQL + programming logic — similar to Oracle’s P-SQL.

Example:

```sql
DECLARE @message NVARCHAR(50) = 'Hello from T-SQL!';
PRINT @message;
```

## **P-SQL ≠ T-SQL**

> They’re _similar in purpose_ but **different dialects** for different databases:

| Feature                  | **P-SQL (Procedural SQL)**   | **T-SQL (Transact-SQL)**              |
| ------------------------ | ---------------------------------- | ------------------------------------------- |
| **Database**       | Oracle                             | Microsoft SQL Server / Azure SQL            |
| **Creator**        | Oracle                             | Microsoft / Sybase                          |
| **Syntax**         | `BEGIN ... END`, `DBMS_OUTPUT` | `BEGIN ... END`, `PRINT`, `TRY/CATCH` |
| **Variables**      | `v_name VARCHAR2(50)`            | `@name NVARCHAR(50)`                      |
| **Error Handling** | `EXCEPTION` block                | `TRY...CATCH`                             |

> 💡 Both let you write stored procedures and add logic to SQL — but **you can’t mix them**. Code written in P-SQL won’t run in SQL Server, and vice versa.

## **SQL Server System Databases** and **User Databases**:

---

### **System Databases** (Built-in, managed by SQL Server)

| Database           | Purpose                                                                                   |
| ------------------ | ----------------------------------------------------------------------------------------- |
| **master**   | Stores login accounts, linked servers, system configuration, initialization info          |
| **model**    | Template for creating new databases — any object here gets copied to new DBs             |
| **msdb**     | Stores SQL Agent jobs, backup history, maintenance plans, alerts                          |
| **tempdb**   | Temporary storage for temp tables, work tables, sorting operations (recreated on restart) |
| **resource** | Hidden system database containing system objects (read-only)                              |

> ⚠️ **Don't modify system databases directly** — they're critical for SQL Server operation.

### 🏢 **SQL Server = A Corporate Office Building**

#### 🏢 **System Databases = Building Infrastructure & Management Offices**

- **`master`** → *Front Desk / HR Office*→ Keeps track of who’s allowed in (logins), what departments exist, and how the building is set up.
- **`model`** → *Blueprint Room*→ Every new department (user database) is built using the same blueprint — add a new office? It starts with this template.
- **`msdb`** → *Facilities & Maintenance Log Book*→ Records when the AC was serviced, who cleaned which floor, when backups (cleaning schedules) happened.
- **`tempdb`** → *Conference Room / Whiteboard Area*→ Used for temporary notes, brainstorming, or quick meetings — wiped clean every morning (server restart).
- **`resource`** → _Hidden Server Room / Electrical Panel_
  → You don’t touch it, but everything runs because of it — contains core system objects.

---

### **User Databases**

- **Custom databases** you create for your applications (e.g., `Sales`, `HR`, `Inventory`).
- Contain your actual business data, tables, stored procedures, views, etc.
- Can be backed up, restored, and managed independently.

### **Parts of a Database**

- **Tables** — store data
- **Indexes** — speed up queries
- **Views** — virtual tables (queries)
- **Stored Procedures** — reusable code
- **Functions** — return values
- **Triggers** — auto-execute on events
- **Schemas** — organize objects

#### 🧑‍💼 **User Databases = Departments (Sales, HR, IT, etc.)**

- Each department has its own:
  - **Tables** → Filing cabinets (store customer data, employee records, etc.)
  - **Views** → Pre-filtered reports (e.g., “Top 10 Sales This Month”)
  - **Stored Procedures** → Standard operating procedures (e.g., “Onboard New Employee”)
  - **Triggers** → Automatic alerts (e.g., “If salary > $100K, notify manager”)

---

> 💡 Think of SQL Server as a well-run office — system databases keep the building running, user databases are where the actual work happens.

## **SQL Server Management Studio (SSMS)**

- Session is a connection to a SQL Server instance, allowing you to execute queries and manage databases.
- Each session has panel window with tabs for query editor, results, messages, and execution plans.
- You can have multiple sessions open, each connected to the same or different SQL Server instances.

## Example of Creating a User Database and Table:

```sql
-- Create a new user database
CREATE DATABASE SalesDB;
-- Switch to the new database
USE SalesDB;
-- Create a table in the database
CREATE TABLE Employees (EmployeeID INT PRIMARY KEY, FirstName NVARCHAR(50), LastName NVARCHAR(50), Department NVARCHAR(50));
```

Note_1: Always ensure you have the necessary permissions to create databases and tables, and be cautious when working with system databases to avoid unintended consequences.
Note_2: Always use `USE DatabaseName;` to switch to the appropriate database before executing queries that manipulate data or structures within that database.
Note_3: Remember to follow best practices for database design, such as normalizing tables and using appropriate data types for columns to ensure efficient storage and query performance.
Note_4: Remember `master` database is read-only and should not be modified directly. Always use `USE master;` to switch to the master database before executing commands that modify system objects.
Note_5: Remember `model` database is a template for new databases. Any changes made to the model database will affect all new databases created afterward, so use it with caution.
Note_6: Remember `tempdb` database is used for temporary storage and is recreated on server restart. Always use `USE tempdb;` to switch to the tempdb database before executing commands that manipulate data or structures within that database.
Note_7: Remember `resource` database is a hidden system database containing system objects. Always use `USE resource;` to switch to the resource database before executing commands that manipulate data or structures within that database.
Note_8: Remember `msdb` database is used for SQL Agent jobs, backup history, maintenance plans, alerts. Always use `USE msdb;` to switch to the msdb database before executing commands that manipulate data or structures within that database.

## **SQL Server Agent** and **MSDB**:

> - “SQL server agent” and **`msdb`** together, possibly in the context of **automating tasks using SQL Server Agent jobs that interact with sequences** — and storing job history in `msdb`.
> - **SQL Server Agent** is a component of SQL Server that allows you to schedule and automate tasks, such as running stored procedures, executing scripts, or performing maintenance tasks.

### ✅ SQL Server Agent:→ The job scheduler service.

- A **Windows service** that automates SQL Server tasks by running scheduled jobs, alerts, and notifications.
- It runs jobs (stored procedures, scripts, SSIS packages, etc.).
- Jobs can **use sequences** — for example, to auto-generate IDs in a nightly process.

### 🎯 Key Components:

- **Jobs** — Tasks to execute (T-SQL scripts, stored procedures, SSIS packages, etc.)
- **Schedules** — When jobs run (daily, weekly, on-demand, etc.)
- **Alerts** — Notifications when specific events occur
- **Operators** — People who receive alerts (email, pager, net send)

---

### 📦 Connection to `msdb` (**`msdb`** is the system database where SQL Server Agent stores):

All SQL Server Agent data is stored in the **`msdb`** system database:

- Job definitions
- Job execution history (success/failure logs)
- Schedules
- Alert configurations

---

### 🔍 Example: View Jobs in `msdb`

```sql
USE msdb;
GO

SELECT name, enabled, date_created
FROM dbo.sysjobs;
```

---

### 🔄 Example Scenario:

You create a job that runs every day at 2 AM to insert new records using a sequence:

```sql
-- Stored procedure
CREATE PROCEDURE dbo.InsertDailyRecord
AS
BEGIN
    INSERT INTO DailyLog (LogID, LogDate)
    VALUES (NEXT VALUE FOR dbo.LogIDSeq, GETDATE());
END;
```

Then, you schedule it via **SQL Server Agent** → Job info and history go into **`msdb`**.

---

Real World Use Case:

- A company wants to automate daily sales data processing. They create a SQL Server Agent job that runs a stored procedure every night to process sales data and generate reports. The job history is stored in `msdb`, allowing the team to monitor job execution and troubleshoot any issues that arise.
- A database administrator (DBA) sets up a SQL Server Agent job to perform regular backups of a critical database. The job is scheduled to run every Sunday at 3 AM, and the backup history is stored in `msdb` for auditing and recovery purposes. If a backup fails, the DBA can check the job history in `msdb` to identify the issue and take corrective action.
- An automated email when a student registers for a course. A SQL Server Agent job is created to monitor the registration table for new entries. When a new student registers, the job triggers an email notification to the course administrator. The job execution history is stored in `msdb`, allowing the administrator to track notifications and ensure they are sent successfully.

---

> 💡 **Note**: Always monitor SQL Server Agent jobs and their history in `msdb` to ensure they are running as expected and to troubleshoot any issues that arise.

## a short MS SQL sample using `tempdb`:

```sql
-- Create a temp table (stored in tempdb automatically)
CREATE TABLE #TempEmployees (
    ID       INT,
    Name     VARCHAR(50),
    Salary   DECIMAL(10, 2)
);

-- Insert sample data
INSERT INTO #TempEmployees VALUES
(1, 'Alice', 75000.00),
(2, 'Bob',   62000.00),
(3, 'Carol', 89000.00);

-- Query the temp table
SELECT * FROM #TempEmployees WHERE Salary > 65000;

-- Clean up (also dropped automatically when session ends)
DROP TABLE #TempEmployees;
```

**Key points:**

- **`#TempTable`** — local temp table, visible only to the current session
- **`##TempTable`** — global temp table, visible to all sessions
- Temp tables live in `tempdb` and are **automatically dropped** when the session ends
- Useful for intermediate results in complex queries or stored procedures

## master database

Generally, the `master` database is the primary system database in SQL Server that stores critical information about the server's configuration, including login accounts, linked servers, system settings, and initialization information. It is essential for the operation of SQL Server, and any modifications to it should be done with caution to avoid impacting the stability and functionality of the server.
And if the `master` database is corrupted or damaged, it can lead to the server becoming unresponsive or inoperable. Therefore, it is crucial to regularly back up the `master` database and ensure that it is properly maintained and monitored. Additionally, it is recommended to have a recovery plan in place to restore the `master` database in case of a failure.

---

# sp_helpdb

- `sp_helpdb` is a system stored procedure in SQL Server that provides information about databases on the server. When executed, it returns details such as database name, size, owner, creation date, and status. This procedure is useful for administrators to quickly get an overview of the databases available on the server and their properties. You can run `EXEC sp_helpdb;` to see a list of all databases or `EXEC sp_helpdb 'DatabaseName';` to get information about a specific database.

We get the following information when we run `sp_helpdb`:

| Name        | Size (MB) | Owner | Created Date        | Status |
| ----------- | --------- | ----- | ------------------- | ------ |
| SalesDB     | 10        | sa    | 2024-06-01 12:00:00 | ONLINE |
| HRDB        | 15        | sa    | 2024-06-02 14:30:00 | ONLINE |
| InventoryDB | 20        | sa    | 2024-06-03 09:45:00 | ONLINE |

But whe we run `sp_helpdb 'newbatch30';` we get the following information:

| name       | db_size  | owner                  | dbid | created     | status                                                                                                                                                                                                        | compatibility_level |
| ---------- | -------- | ---------------------- | ---- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------- |
| newbatch30 | 16.00 MB | DESKTOP-PA67SFR\Ram_Ji | 11   | Feb 27 2026 | Status=ONLINE, Updateability=READ_WRITE, UserAccess=MULTI_USER, Recovery=FULL, Version=998, Collation=Latin1_General_CI_AS, SQLSortOrder=0, IsAutoCreateStatistics, IsAutoUpdateStatistics, IsFullTextEnabled | 170                 |

| name           | field | filename                                                                                | filegroup | size    | maxsize       | growth   | usage     | file type        |
| -------------- | ----- | --------------------------------------------------------------------------------------- | --------- | ------- | ------------- | -------- | --------- | ---------------- |
| newbatch30     | 1     | C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\newbatch30.mdf     | PRIMARY   | 8192 KB | Unlimited     | 65536 KB | data only | -- metadata file |
| newbatch30_log | 2     | C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\newbatch30_log.ldf | NULL      | 8192 KB | 2147483648 KB | 65536 KB | log only  | -- log file      |

You can see that ndf file is not there because we have only one data file (mdf) and one log file (ldf) for this database. If we had multiple data files, we would see ndf files listed as well. But you will be having only one log file (ldf) for a database, so you will never see multiple ldf files in the output of `sp_helpdb`.

mdf file stores the actual data of the database, while ldf file stores the transaction log, which records all changes made to the database.

---

## Schema

_Schema is like a container of objects of same kind and also blueprint of the database. It is a logical structure that organizes database objects into a hierarchical structure. Each schema contains a set of database objects, such as tables, views, stored procedures, functions, and triggers. Schemas are used to logically group database objects and provide a way to manage permissions and access control. For example, you might have a schema called "Sales" that contains all the tables and stored procedures related to sales data, while another schema called "HR" contains all the objects related to human resources. Schemas help in managing permissions and access control, as you can grant or revoke permissions on a schema level rather than on individual objects._

### Example of creating a schema and a table within that schema:

```sql
-- Create a new schema
CREATE SCHEMA Sales;
-- Create a table within the Sales schema
CREATE TABLE Sales.Orders (OrderID INT PRIMARY KEY, OrderDate DATE, CustomerID INT);
```

In this example, we created a new schema called "Sales" and then created a table called "Orders" within that schema. The table has three columns: OrderID, OrderDate, and CustomerID. By organizing the table within the Sales schema, we can easily manage permissions and access control for all objects related to sales data.

### Accessing objects within a schema:

To access objects within a schema, you need to specify the schema name before the table name. For example, to select all rows from the "Orders" table within the "Sales" schema, you would use the following query:

```sql
select * from Sales.Orders; -- select * from schema_name.table_name;
```

So, we can think that we are accessing the "Orders" table from the "Sales" schema, not from the "dbo" schema. And we can use the schema name to avoid ambiguity and ensure that we are accessing the correct objects.

There can be multiple tables within a schema, and you can access them using the schema name followed by the table name. For example, if we have another table called "Customers" within the "Sales" schema, we can access it using the following query:

```sql
select * from Sales.Customers; -- select * from schema_name.table_name;
```

Also, schemas can be owned by different users, and permissions can be granted or revoked on a schema level rather than on individual objects. This allows for easier management of permissions and access control for groups of related objects.

And, there can be multiple schemas in a database, and you can access them using the schema name followed by the table name. For example, if we have another schema called "HR" that contains all the objects related to human resources, we can access it using the following query:

```sql
select * from HR.Employees; -- select * from schema_name.table_name;
```

> Note: `*` is used to select all columns from the table, but it is generally recommended to specify the column names instead of using \* for better performance and readability. For example:

```sql
select OrderID, OrderDate, CustomerID from Sales.Orders; -- select specific columns from schema_name.table_name;
```

## dbo.tablename

In SQL Server, `dbo` stands for "database owner" and is the default schema for a database. When you create a new database, the `dbo` schema is automatically created, and any objects (tables, views, stored procedures, etc.) that you create without specifying a schema will be placed in the `dbo` schema by default.

We use `select * from dbo.TableName;` to access the table named "TableName" that is located within the `dbo` schema. The `dbo` schema is a common default schema used for organizational purposes, and it helps to avoid naming conflicts between objects in different schemas.

### Key points:

- **Schema**: A logical structure that organizes database objects into a hierarchical structure.
- **Schema Objects**: Database objects such as tables, views, stored procedures, functions, and triggers.
- **Schema Permissions**: Permissions can be granted or revoked on a schema level rather than on individual objects.
- **Schema Ownership**: The owner of a schema is the user who created it.

---

## drop vs delete vs truncate

| Command            | Description                                                       | Usage Example                                         | Key Differences                                                                |
| ------------------ | ----------------------------------------------------------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------ |
| `DROP TABLE`     | Deletes the entire table along with all its data and constraints. | `DROP TABLE Employees;`                             | Deletes the table and all its data, including indexes and constraints.         |
| `DELETE`         | Deletes specific rows from a table based on a condition.          | `DELETE FROM Employees WHERE Department = 'Sales';` | Deletes specific rows from the table, but does not remove the table structure. |
| `TRUNCATE TABLE` | Deletes all rows from a table without logging the operation.      | `TRUNCATE TABLE Employees;`                         | Deletes all rows from the table, but does not remove the table structure.      |

### Key Differences:

- **Logging**: `DROP TABLE` logs the operation, which can be useful for auditing and recovery purposes. `DELETE` and `TRUNCATE TABLE` do not log the operation, which can be faster but less useful for auditing and recovery purposes.
- **Performance**: `DROP TABLE` is slower than `DELETE` and `TRUNCATE TABLE` because it involves logging the operation and potentially rebuilding the table. `DELETE` and `TRUNCATE TABLE` are faster because they do not involve logging the operation and do not require rebuilding the table.
- **Data Integrity**: `DROP TABLE` is more destructive and can lead to data loss if not handled properly. `DELETE` and `TRUNCATE TABLE` are less destructive and can be used to clean up data without losing it.

### Note:

_Always use `DROP TABLE` with caution, as it permanently deletes the table and all its data. If you need to delete specific rows from a table, use `DELETE` or `TRUNCATE TABLE`. If you need to clean up data without losing it, use `TRUNCATE TABLE`. Always back up your data before performing any operations that could potentially delete or modify data. Always rethink while using `DROP Database` because it will delete the entire database and all its data, which can lead to significant data loss if not handled properly. Always ensure that you have a backup of your database before using `DROP Database`, and use it with caution to avoid unintended consequences._

**To delete the entire data (table) including its structure:**
Use the `DROP` statement:

```sql
DROP TABLE table_name;
```

This removes the table and all its data permanently.

**To delete certain data (rows) but keep the table structure:**
Use the `DELETE` statement:

```sql
DELETE FROM table_name WHERE condition;
```

For example: `DELETE FROM users WHERE id = 5;` removes specific rows.

**To delete all data (all rows) but keep the table structure:**
Use the `TRUNCATE TABLE` statement:

```sql
TRUNCATE TABLE table_name;
```

This removes all rows from the table quickly, but the table structure remains intact.

If you need to delete all data but keep the table structure, `DELETE FROM table_name;` (without a WHERE clause) works, though some databases also support `TRUNCATE TABLE` for faster bulk deletion. Note that `TRUNCATE TABLE` is faster than `DELETE` without a WHERE clause because it does not log individual row deletions.

---

## Alter vs Insert vs Update

| Command         | Description                                                                                                   | Usage Example                                                                             | Key Differences                                                            |
| --------------- | ------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------- | -------------------------------------------------------------------------- |
| `ALTER TABLE` | Modifies the structure of a table (ALTER TABLE table ADD column datatype).                                    | `ALTER TABLE Employees ADD Department NVARCHAR(50);`                                    | Modifies the structure of the table, adding a new column.                  |
| `INSERT INTO` | Inserts new records into a table (INSERT INTO table SET column1=value1, column2=value2, ... WHERE condition). | `INSERT INTO Employees (EmployeeID, FirstName, LastName) VALUES (1, 'Alice', 'Smith');` | Inserts new records into the table, but does not modify the existing data. |
| `UPDATE`      | Modifies existing data in a table (UPDATE table SET column1=value1, column2=value2, ... WHERE condition).     | `UPDATE Employees SET Department = 'Sales' WHERE EmployeeID = 1;`                       | Modifies existing data in the table, but does not add new records.         |

### Key Differences:

- **Performance**: `ALTER TABLE` is slower than `INSERT INTO` and `UPDATE` because it involves logging the operation and potentially rebuilding the table. `INSERT INTO` and `UPDATE` are faster because they do not involve logging the operation and do not require rebuilding the table.
- **Data Integrity**: `ALTER TABLE` is more destructive and can lead to data loss if not handled properly. `INSERT INTO` and `UPDATE` are less destructive and can be used to clean up data without losing it. Always back up your data before performing any operations that could potentially delete or modify data. Always ensure that you have a backup of your database before using `ALTER TABLE`, and use it with caution to avoid unintended consequences.

**To modify the structure of a table:**
Use the `ALTER TABLE` statement:

```sql
ALTER TABLE table_name ADD column_name datatype;
ALTER TABLE table_name MODIFY column_name datatype;
ALTER TABLE table_name DROP COLUMN column_name;
```

This adds a new column to the table.
**To insert new records (data into rows) into a table:**
Use the `INSERT INTO` statement:

```sql
INSERT INTO table_name (column1, column2, ...) VALUES (value1, value2, ...);
```

This inserts new records into the table.
**To modify existing data in a table:**
Use the `UPDATE` statement:

```sql
UPDATE table_name SET column1 = value1, column2 = value2, ... WHERE condition;
```

This modifies existing data in the table.
For example: `UPDATE Employees SET Department = 'Sales' WHERE EmployeeID = 1;` updates the department for the employee with ID 1 to 'Sales'.

### Note:

_Always use `ALTER TABLE` with caution, as it permanently modifies the table and all its data. If you need to modify the structure of a table, use `ALTER TABLE`. If you need to insert new records into a table, use `INSERT INTO`. If you need to modify existing data in a table, use `UPDATE`. Always back up your data before performing any operations that could potentially delete or modify data. Always ensure that you have a backup of your database before using `ALTER TABLE`, and use it with caution to avoid unintended consequences. Always think twice before using `ALTER TABLE` to avoid unintended consequences. Always ensure that you have a backup of your database before using `ALTER TABLE`, and use it with caution to avoid unintended consequences._

## Granting control permissions to users:

```sql
SELECT * FROM dbo.tablename;
```

> **Fetches all data** from the table — but only works if the user has `SELECT` permission.

---

```sql
GRANT SELECT ON DBO.TABLENAME TO SWETA;
```

> **Gives SWETA read-only access** — she can view data, but not change it.

---

```sql
GRANT SELECT, DELETE ON DBO.TABLENAME TO SWETA;
```

> **Gives SWETA read + delete rights** — she can view _and_ remove rows from the table.

---

✅ Each builds on the last — from _viewing_ to _viewing + deleting_.
🔒 Always remember: **No grant = no access**, even for valid queries.

### Note:

_Always use `GRANT` with caution, as it can potentially give users access to sensitive data or allow them to perform actions that could modify or delete data. Always ensure that you have a backup of your database before granting permissions, and use it with caution to avoid unintended consequences. Always think twice before granting permissions to users, and ensure that they only have the necessary permissions to perform their job functions. Always follow the `principle of least privilege` when granting permissions to users, giving them only the permissions they need to perform their tasks and nothing more._

_Another important point to remember is that permissions can be granted at different levels, such as database level, schema level, or object level. Always ensure that you are granting permissions at the appropriate level to avoid unintended consequences. For example, granting `SELECT` permission on a specific table allows the user to view data from that table, but granting `SELECT` permission on the entire database would allow the user to view data from all tables in the database, which may not be desirable. Always review and audit permissions regularly to ensure that they are still appropriate and necessary for users._

```sql
GRANT CONTROL ON DATABASE::YourDatabaseName TO YourUserName;
```

> **Gives full admin power** — user can do _anything_ in the database (create, delete, modify, even drop it).
> 🔐 Use only for trusted admins — **extremely powerful**.

To grant control permissions to users in SQL Server, you can use the `GRANT` statement. Control permissions allow a user to manage the database and its objects, including creating, altering, and dropping tables, views, stored procedures, and other database objects.
Here’s an example of how to grant control permissions to a user:

### Example:

```sql
GRANT CONTROL ON DATABASE::SalesDB TO JohnDoe;
```

This command grants control permissions on the `SalesDB` database to the user `JohnDoe`, allowing them to manage the database and its objects.

### **DBA and its related job role**:

_A Database Administrator (DBA) is responsible for the installation, configuration, maintenance, and security of a database. They ensure that the database is available, secure, and performs well. DBAs often have control permissions to manage the database effectively. They may also be responsible for tasks such as backup and recovery, performance tuning, and user management._

## Data Type:

- Defines the type of data that can be stored in a column (e.g., `INT`, `VARCHAR`, `DATE`).
- Important for data integrity and performance — choosing the right data type can optimize storage and query performance (e.g., using `INT` for numeric data instead of `VARCHAR`).

### Example of creating a table with specified data types:

```sql
CREATE TABLE Employees (
      EmployeeID INT PRIMARY KEY,
      FirstName NVARCHAR(50),
      LastName NVARCHAR(50),
      Department NVARCHAR(50),
      Salary DECIMAL(10, 2),
      HireDate DATE
   );
```

### 1. **SQL (Structured Query Language)**

Used to manage and query relational databases.

```sql
SELECT * FROM Employees WHERE Department = 'Engineering';
```

---

### 2. **MS SQL Data Types** (from the image)

Examples of common data types in Microsoft SQL Server:

- **INT** – Whole numbers

  ```sql
  DECLARE @Age INT = 25;
  ```
- **VARCHAR(n)** – Variable-length string

  ```sql
  DECLARE @Name VARCHAR(50) = 'Alice';
  ```
- **DATETIME** – Date and time

  ```sql
  DECLARE @HireDate DATETIME = '2026-03-23 10:00:00';
  ```
- **DECIMAL(p,s)** – Precise numeric values

  ```sql
  DECLARE @Price DECIMAL(10,2) = 19.99;
  ```

---

### 3. **Purpose** (of Data Types)

Ensures **data integrity** and correct **storage format**.

> _Example:_ Using `INT` for age prevents storing text like `'twenty-five'`.

---

### 4. **Characteristics**

- **Storage Requirements** – `INT` uses 4 bytes, `VARCHAR(50)` uses variable space.
- **Data Precision** – `DECIMAL(10,2)` stores exactly 2 decimal places.

---

### 5. **Impact**

- **Performance** – Choosing `INT` over `VARCHAR` for IDs speeds up joins.
- **Storage Efficiency** – Using `DATE` instead of `DATETIME` saves space if time isn’t needed.

If you want to store **names in multiple languages** (e.g., English, Chinese, Arabic, Hindi), you should use **Unicode-compatible data types** in SQL Server:

### ✅ Recommended Data Type: `NVARCHAR(n)`

- Stores **Unicode** characters (supports all languages).
- Uses **2 bytes per character** (vs 1 byte for `VARCHAR`).
- Prefix string literals with `N` to indicate Unicode.

```sql
DECLARE @Name NVARCHAR(100) = N'张三';  -- Chinese
DECLARE @Name2 NVARCHAR(100) = N'أحمد'; -- Arabic
DECLARE @Name3 NVARCHAR(100) = N'अमित'; -- Hindi
```

### ❌ Avoid `VARCHAR` for multilingual data:

```sql
-- This may corrupt or lose data:
DECLARE @BadName VARCHAR(100) = '张三'; -- ❌ May show as ???? or乱码
```

### 💡 Best Practice:

- Use `NVARCHAR(MAX)` for flexible-length multilingual names.
- Always prefix string literals with `N` when inserting Unicode data:

```sql
INSERT INTO Users (FullName) VALUES (N'José'), (N'मोहन'), (N'محمود');
```

This ensures your database correctly stores and displays names in **any language**.

When storing **multilingual names** using `NVARCHAR`, here’s what you need to know about **storage requirements**:

---

### 📦 Storage per Character:

- **`NVARCHAR`** = **2 bytes per character** (Unicode UTF-16)
- **`VARCHAR`** = 1 byte per character (ASCII/Latin only — _not safe for multilingual_)

> Example:
> `N'张三'` (2 Chinese characters) → **4 bytes**
> `N'José'` (4 characters) → **8 bytes**

---

### 📏 Total Storage Calculation:

```text
Storage (bytes) = Number of Characters × 2
```

| Name (Unicode)    | Characters | Storage (Bytes) |
| ----------------- | ---------- | --------------- |
| `N'张三'`       | 2          | 4               |
| `N'José'`      | 4          | 8               |
| `N'अमित'`   | 4          | 8               |
| `N'محمود'` | 5          | 10              |

---

### 💡 Tip:

- Use `NVARCHAR(255)` or `NVARCHAR(500)` for names — gives room for long multilingual names.
- Avoid `NVARCHAR(MAX)` for simple name fields — it’s overkill and can impact performance.

---

✅ **Bottom Line**:
Use `NVARCHAR` for multilingual names — it’s slightly heavier (2x storage vs `VARCHAR`), but **essential** for correctness and global support.

### `Student_demo` table:

```sql
create table Student_demo
(
    stu_ID int,
    stu_Name varchar(50),        -- ❌ Not ideal for multilingual names
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)       -- ✅ Good for emails (may contain Unicode)
);
```

---

### 🚫 Problem: `stu_Name varchar(50)`

- `VARCHAR` stores **non-Unicode** data (1 byte per character).
- Will **corrupt or lose data** if you insert names like `张三`, `José`, or `محمود`
- Even if you think you won’t need multilingual names now, business needs can change — switching later is painful

---

### ✅ Fix: Use `NVARCHAR` for `stu_Name`

```sql
stu_Name nvarchar(50)  -- ✅ Stores any language, 2 bytes per character
```

> Example:
> `N'张三'` → 2 characters × 2 bytes = **4 bytes**
> `N'José'` → 4 characters × 2 bytes = **8 bytes**

---

### 💡 Storage Impact?

- `NVARCHAR(50)` uses **up to 100 bytes** per row (2 × 50) — but only stores what’s used.
- `VARCHAR(50)` uses **up to 50 bytes** — but risks data loss for non-Latin names

> **Trade-off**: Slightly more storage for `NVARCHAR`, but **essential for correctness**

---

### 📌 Recommendation:

Update your table to:

```sql
create table Student_demo
(
    stu_ID int,
    stu_Name nvarchar(50),       -- ✅ Safe for any language
    stu_address nvarchar(100),  -- ✅ Also consider for addresses (multilingual)
    stu_DOB date,
    stu_email nvarchar(50)
);
```

This ensures **future-proofing** and **data integrity** for global users

### Schema & Table

```sql
create table College.Student_demo
(
    stu_ID int,
    stu_Name varchar(50),
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)
);

select * from College.Student_demo;

create schema College;
```

> **Schema**: A logical container for database objects (tables, views, etc.) that helps organize and manage permissions.
> **Table**: A structured set of data organized in rows and columns, defined within a schema or simply an object. In this example, `Student_demo` is a table within the `College` schema.

**Note**:

- You must create the schema before creating the table within it. So, the correct order is to first create the `College` schema and then create the `Student_demo` table within that schema.
- dbo is the default container that is not named where school, college, university are other named containers.

## Use

Use `use`.

```sql
use database_name
go 

create table College.Student_demo
(
    stu_ID int,
    stu_Name varchar(50),
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)
);
```

## Char vs Varchar vs nvarchar

| Data Type       | Description                                                                                      | Storage Size                                          | Use Case                                                                                                                                   |
| --------------- | ------------------------------------------------------------------------------------------------ | ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `CHAR(n)`     | Fixed-length non-Unicode string. Always uses`n` bytes, padding with spaces if data is shorter. | `n` bytes                                           | Use when storing data of consistent length (e.g., country codes, fixed-length identifiers, phone numbers if digits are fixed).             |
| `VARCHAR(n)`  | Variable-length non-Unicode string. Uses 1 byte per character plus 2 bytes for length.           | Up to`n` bytes + 2 bytes for length                 | Use when storing variable-length data that does not require Unicode (e.g., names, addresses, phone numbers(even if digits are not fixed)). |
| `NVARCHAR(n)` | Variable-length Unicode string. Uses 2 bytes per character plus 2 bytes for length.              | Up to`n` characters × 2 bytes + 2 bytes for length | Use when storing variable-length data that requires Unicode support (e.g., multilingual names, international addresses).                   |

## phone number

### ✅ Best Choice: `VARCHAR`

Use:

```sql
phone_number VARCHAR(15)
```

---

### 🔹 Why `VARCHAR`?

* Stores only actual data (no extra spaces)
* Supports variable length (country codes, formats)
* More flexible and efficient

---

### 🔹 Why NOT `CHAR`?

* Fixed length → adds unwanted spaces
* Phone numbers aren’t always same length
* Less practical in real-world systems

---

### 🔹 Key Insight

Phone numbers are **strings, not numbers**
→ Don’t use `INT` or `BIGINT`

---

### 🔹 Standard Limit

Based on International Telecommunication Union (E.164):

* Max length = **15 digits**

---

### ✔️ Final

👉 Use **`VARCHAR(15)`** — clean, flexible, industry standard

* ✔️ You can store numbers like: `09876543210`
* ✔️ Leading `0` is preserved
* ✔️ Works for formats like `+919876543210`

---

### ❌ If you use numeric types (`INT`, `BIGINT`)

* `09876543210` → becomes `9876543210`
* Leading `0` is **lost**

---

### ✔️ Final Rule

👉 Always store phone numbers as **`VARCHAR`** if you want to keep leading zeros and formatting intact.
