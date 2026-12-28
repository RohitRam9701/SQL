# 📅 01/02/2026 — SQL Server Tables, Data Types, and Constraints

---

## 🗂️ Part 1: Schemas and Table Organization

### Understanding Schemas

**What is a Schema?**
- A **logical container** for database objects (tables, views, procedures)
- Think of it as a **folder system** for organizing database objects
- Helps with **security** and **organization** in large databases

### Creating Tables in Different Schemas

```sql
USE newbatch30;
GO

-- Create a custom schema
CREATE SCHEMA College;
GO

-- Table in College schema
CREATE TABLE College.Student_demo
(
    stu_ID INT,
    stu_Name VARCHAR(50),
    stu_address VARCHAR(50),
    stu_DOB DATE,
    stu_email NVARCHAR(50)
);

-- Tables in default dbo schema
CREATE TABLE dbo.Student_demo
(
    stu_ID INT,
    stu_Name VARCHAR(50),
    stu_address VARCHAR(50),
    stu_DOB DATE,
    stu_email NVARCHAR(50)
);

CREATE TABLE dbo.Student_demo1231
(
    stu_ID INT,
    stu_Name VARCHAR(50),
    stu_address VARCHAR(50),
    stu_DOB DATE,
    stu_email NVARCHAR(50)
);
```

**📌 Key Concepts:**
- **Three tables created:** 1 in `College` schema, 2 in `dbo` schema
- `dbo` is the **default schema** — if you don't specify a schema, SQL Server uses `dbo`
- **Fully qualified name:** `SchemaName.TableName` (e.g., `College.Student_demo`)
- Always use fully qualified names for clarity in production code

---

### Viewing and Dropping Tables

```sql
-- List all user-defined tables in current database
SELECT * FROM sys.tables;

-- Drops dbo.Student_demo (default schema)
DROP TABLE Student_demo;

-- Drops College.Student_demo (explicit schema required)
DROP TABLE College.Student_demo;
```

**⚠️ Important:**
- `DROP TABLE Student_demo` drops `dbo.Student_demo` because `dbo` is default
- To drop from another schema, **must specify** the schema name

---

## 🏗️ Part 2: Creating a Production-Ready Table

```sql
USE newbatch30;
GO

-- View existing tables
SELECT * FROM sys.tables;

-- Create a comprehensive student table
CREATE TABLE dbo.Student_demo 
(
    STU_ID INT,                     -- Student ID (integer)
    STU_NAME VARCHAR(50),           -- Name (ASCII, max 50 chars)
    STU_DOB DATE,                   -- Date of Birth (date only)
    EMAIL NVARCHAR(100),            -- Email (Unicode for international chars)
    STU_PHONENO CHAR(10),           -- Phone (fixed 10 digits, padded with spaces)
    STU_GPA DECIMAL(3, 2),          -- GPA (1 digit before decimal, 2 after)
    STU_ENROLLMENTDATE DATETIME     -- Enrollment date and time
);
```

---

## 📊 Part 3: Understanding Data Types

### Text Data Types

| Data Type | Storage | Use Case | Example |
|-----------|---------|----------|---------|
| `VARCHAR(n)` | Variable-length, non-Unicode | English text, names, addresses | `'John Smith'` |
| `NVARCHAR(n)` | Variable-length, Unicode | International text, multilingual | `'मनीष'`, `'José'` |
| `CHAR(n)` | Fixed-length, non-Unicode | Fixed codes (phone, zip) | `'9876543210'` (padded) |

**🔍 Key Differences:**

**VARCHAR vs NVARCHAR:**
- `VARCHAR`: 1 byte per character (English/ASCII only)
- `NVARCHAR`: 2 bytes per character (supports all languages)
- Use `NVARCHAR` for **emails** and fields that might contain international characters

**VARCHAR vs CHAR:**
- `VARCHAR(50)`: Stores 'Hi' using 2 bytes
- `CHAR(50)`: Stores 'Hi' using 50 bytes (48 spaces added automatically)
- Use `CHAR` when length is **always the same** (e.g., country codes, phone numbers)

### Numeric Data Types

| Data Type | Range | Storage | Use Case |
|-----------|-------|---------|----------|
| `INT` | -2,147,483,648 to 2,147,483,647 | 4 bytes | Student IDs, counts |
| `DECIMAL(p,s)` | Depends on precision | 5-17 bytes | GPA, prices, percentages |

**💡 DECIMAL(p, s) Deep Dive:**

`DECIMAL(3,2)` breakdown:
- **Precision (p) = 3**: Total number of digits
- **Scale (s) = 2**: Digits after decimal point
- Valid range: `-9.99` to `9.99`

```
DECIMAL(3,2) examples:
✅ 8.50   (1 digit before, 2 after)
✅ 9.99   (1 digit before, 2 after)
✅ 0.75   (1 digit before, 2 after)
❌ 10.50  (ERROR: needs 2 digits before decimal)
❌ 8.567  (ERROR: too many digits after decimal)
```

**Common DECIMAL Configurations:**

| Declaration | Max Value | Use Case |
|-------------|-----------|----------|
| `DECIMAL(3,2)` | 9.99 | GPA (0.00 to 9.99) |
| `DECIMAL(4,2)` | 99.99 | Percentages, small prices |
| `DECIMAL(10,2)` | 99,999,999.99 | Currency, salaries |
| `DECIMAL(5,2)` | 999.99 | Weights, measurements |

**Example Fix:**
```sql
-- To store GPA of 12.54, change to:
STU_GPA DECIMAL(4, 2)  -- Allows up to 99.99
```

### Date and Time Data Types

| Data Type | Stores | Example | Use Case |
|-----------|--------|---------|----------|
| `DATE` | Date only | `'2000-03-14'` | Birth dates, deadlines |
| `DATETIME` | Date + Time | `'2026-01-02 14:30:00'` | Enrollment timestamp, logs |
| `TIME` | Time only | `'14:30:00'` | Class schedules |
| `DATETIME2` | More precise datetime | `'2026-01-02 14:30:00.1234567'` | High-precision logs |

---

## 📥 Part 4: Inserting Data

### Basic INSERT Syntax

```sql
INSERT INTO table_name (column1, column2, column3, ...)
VALUES (value1, value2, value3, ...);
```

### Single Row Insert (Partial Columns)

```sql
INSERT INTO dbo.Student_demo (STU_ID, STU_NAME, EMAIL, STU_PHONENO, STU_GPA)
VALUES (9, 'KISHORE', 'KISHORE.G@GMAIL.COM', '9742816224', 8.5);
```

**⚠️ What Happens to Missing Columns?**

When you don't specify a column in `INSERT`:

1. **If column has DEFAULT constraint** → Uses default value
2. **If column allows NULL** → Inserts `NULL`
3. **If column is NOT NULL with no default** → **ERROR**

```sql
-- Example demonstrating different scenarios
CREATE TABLE TestInsert
(
    ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,              -- ERROR if not provided
    City VARCHAR(50),                        -- NULL if not provided
    CreatedDate DATETIME DEFAULT GETDATE()   -- Uses GETDATE() if not provided
);

-- ✅ This works:
INSERT INTO TestInsert (ID, Name) 
VALUES (1, 'Alice');
-- Result: ID=1, Name='Alice', City=NULL, CreatedDate='2026-01-02 ...'

-- ❌ This fails:
INSERT INTO TestInsert (ID, City) 
VALUES (2, 'Mumbai');
-- ERROR: Name cannot be NULL
```

### Bulk Insert (Multiple Rows)

```sql
INSERT INTO dbo.Student_demo 
(STU_ID, STU_NAME, STU_DOB, EMAIL, STU_PHONENO, STU_GPA, STU_ENROLLMENTDATE)
VALUES
(101, 'HISHORE', '1986-09-27', 'HISHORE.G@GMAIL.COM', '9742816224', 8.50, GETDATE()),
(102, 'LAKSHITA', '2004-06-14', 'LAK.S@GMAIL.COM', '9704545455', 8.70, GETDATE()),
(103, 'Swetha', '1999-06-12', 'swetha23@gmail.com', '9876546709', 8.70, GETDATE()),
(104, 'Krithika', '1995-08-12', 'Krithika@gmail.com', '9876547431', 7.80, GETDATE()),
(105, 'AMIT', '2003-04-08', 'AMITKUMAR@GMAIL.COM', '1234567890', 9.00, GETDATE()),
(106, 'Rishabh', '2002-04-05', 'rishabh@gmail.com', '9999888867', 8.90, GETDATE()),
(107, 'RIZWAN', '1984-11-19', 'MR4993779@GMAIL.COM', '9902614430', 8.50, GETDATE()),
(108, 'Pratik', '1998-09-29', 'pratik.s@outlook.com', '0987654321', 9.50, GETDATE()),
(109, 'HIBA', '1999-11-22', 'hibansha@gmail.com', '9876543210', 9.00, GETDATE()),
(110, 'Aman', '2000-11-11', 'aman@gmail.com', '2134567890', 9.50, GETDATE()),
(111, 'PAYAL', '1999-10-05', 'PAYAL@GMAIL.COM', '9876543210', 8.50, GETDATE()),
(112, 'SUMA', '1984-04-12', 'SAVI@GMAIL.COM', '3425678452', 9.00, GETDATE()),
(113, 'MANISHA', '1995-08-31', 'MANISHA.M@gmail.com', '9912114623', 8.67, GETDATE()),
(114, 'Nasar', '1990-11-21', 'nasar@gmail.com', '0502264610', 9.50, GETDATE()),
(115, 'Kalainandhini', '2000-03-14', 'kalainandhini@gmail.com', '1235648970', 9.00, GETDATE()),
(116, 'Varshith', '2006-10-19', 'varshith1232@gmail.com', '1235648970', 9.00, GETDATE()),
(117, 'NARENDRA', '1999-09-27', 'NAREN.S@GMAIL.COM', '9423416224', 8.60, GETDATE()),
(118, 'Kalidasan', '2003-12-09', 'kalidasan.dev@gmail.com', '1144527863', 8.90, GETDATE());
```

**💡 Built-in Functions:**
- `GETDATE()`: Returns current server date and time
- Used here to automatically timestamp enrollment

---

## 🏢 Part 5: Manual vs Automated Data Entry

### Manual Data Entry (Learning/Testing)

| Method | Use Case |
|--------|----------|
| **Manual INSERT** | Learning SQL, testing, small samples |
| **Quick prototyping** | Sample data creation |

**Use Cases:**
- ✅ Learning SQL
- ✅ Testing small datasets
- ✅ Quick prototyping
- ✅ Sample data creation

### Automated Data Entry (Production Systems)

In **real-world applications**, data doesn't come from manual `INSERT` statements:

| Method | How It Works | Example Systems |
|--------|--------------|-----------------|
| **Application APIs** | User fills form → API inserts data | Student registration portal |
| **ETL Pipelines** | Extract, Transform, Load processes | Data warehousing, reporting |
| **Integration Services** | Automated data sync between systems | SSIS, Azure Data Factory |
| **Scheduled Jobs** | Periodic batch inserts | Nightly data imports |
| **Bulk Import Tools** | CSV/Excel file uploads | SQL Server BULK INSERT |
| **Message Queues** | Event-driven inserts | RabbitMQ, Kafka → SQL |

**🏦 Real-World Examples:**

| System Type | How Data Gets In |
|-------------|------------------|
| **Banking (OLTP)** | ATM transaction → API → INSERT into Transactions table |
| **E-commerce** | Customer clicks "Buy" → App → INSERT into Orders table |
| **School System** | Admin enrolls student via portal → INSERT into Students |
| **Government DB** | Citizen submits form → Integration service → INSERT |

**OLTP (Online Transaction Processing):**
- High-volume, real-time systems
- Examples: Banking, e-commerce, booking systems
- Thousands/millions of INSERTs per day
- All automated through applications

---

## 🖥️ Part 6: SQL Server vs SSMS

**Common Misconception:** "I'm working in SSMS, so SSMS is the database"

### The Truth:

| Component | What It Is | Role |
|-----------|------------|------|
| **SQL Server Database Engine** | The actual database software (service) | Stores data, executes queries, manages transactions |
| **SSMS (SQL Server Management Studio)** | A GUI client application | Tool to connect to SQL Server and manage it |

**🚗 Analogy:**
- **SQL Server** = The car engine (does the actual work)
- **SSMS** = The dashboard and steering wheel (helps you control it)

**Other Tools That Can Connect to SQL Server:**
- Azure Data Studio
- Visual Studio
- Python (pyodbc, sqlalchemy)
- C# applications (ADO.NET, Entity Framework)
- Web apps (Node.js, PHP)

**Key Points:**
- SSMS is **NOT** the database — it's a **client tool**
- SQL Server runs as a **Windows service** in the background
- Multiple users can connect to SQL Server from different tools simultaneously
- SSMS just makes it easier to write queries and manage objects

---

## 🔗 Part 7: Entity-Relationship (ER) Model

### What is an ER Model?

An **ER (Entity-Relationship) Model** is a blueprint showing:
- What **entities** (tables) exist
- How they **relate** to each other
- What **attributes** (columns) each entity has

**Common Entities in Systems:**
- Admin, Customer, Orders, Products
- Students, Courses, Enrollments
- Employees, Departments, Projects

### Types of Relationships

| Relationship Type | Definition | Example |
|-------------------|------------|---------|
| **One-to-One (1:1)** | One record in A relates to one in B | Person ↔ Passport |
| **One-to-Many (1:M)** | One record in A relates to many in B | Student → Enrollments |
| **Many-to-Many (M:N)** | Many in A relate to many in B | Students ↔ Courses |

### Cardinality and Dependency

**Cardinality** defines the **number of instances** in a relationship:
- 1 student can enroll in **many** courses
- 1 course can have **many** students
- 1 customer can place **many** orders

**Dependency Between Tables:**
- Orders depend on Customers
- Can't create an order without a customer
- Managed through **Foreign Keys**

---

## 🔑 Part 8: Keys and Relationships - The Complete Picture

### The Problem: How to Connect Two Tables?

**📊 Table 1: Students (Parent)**

| student_id | name    |
|------------|---------|
| 1          | Alice   |
| 2          | Bob     |
| 3          | Charlie |

**📊 Table 2: Marks (Child)**

| student_id | subject | score |
|------------|---------|-------|
| 1          | Math    | 85    |
| 1          | Science | 90    |
| 2          | Math    | 78    |
| 3          | Science | 92    |

**❓ Question:** How do we know which marks belong to which student?

**✅ Answer:** Through the **common column** `student_id` (the **key**)

### Understanding Keys

| Term | Definition | Example |
|------|------------|---------|
| **Primary Key (PK)** | Unique identifier in parent table | `student_id` in Students |
| **Foreign Key (FK)** | Reference to PK in child table | `student_id` in Marks |
| **Common Column** | Column that links tables | `student_id` (appears in both) |

**What the instructor meant:**
> "You need a **key** to relate two tables"

This means:
1. A **common column** must exist in both tables
2. In the **parent table**, it should be a **Primary Key**
3. In the **child table**, it becomes a **Foreign Key**

### Primary Key (PK) - Deep Dive

**Definition:**
- **Uniquely identifies** each record in a table
- **Cannot be NULL**
- **Cannot have duplicates**

```sql
-- Single column primary key
CREATE TABLE Students
(
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

-- Composite primary key (combination of columns)
CREATE TABLE Enrollments
(
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id)  -- Both together must be unique
);
```

**Rules:**
- ✅ Only ONE primary key per table
- ✅ Can be single column OR combination (composite key)
- ✅ Automatically creates **clustered index** (sorts data)
- ✅ Cannot contain NULLs
- ✅ Cannot have duplicates

### Foreign Key (FK) - Deep Dive

**Definition:**
- **Links** a column in child table to the **Primary Key** of parent table
- **Enforces referential integrity**
- Can have duplicate values (many marks for same student)

```sql
CREATE TABLE Marks
(
    mark_id INT PRIMARY KEY,
    student_id INT,  -- This is the Foreign Key
    subject VARCHAR(50),
    score INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

-- With cascading actions
CREATE TABLE OrderItems
(
    item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON DELETE CASCADE      -- Delete items when order is deleted
        ON UPDATE CASCADE      -- Update items when order_id changes
);
```

**What Foreign Key Prevents:**
```sql
-- ❌ This will FAIL:
INSERT INTO Marks (mark_id, student_id, subject, score)
VALUES (1, 999, 'Math', 85);
-- ERROR: student_id 999 doesn't exist in Students table

-- ✅ This will SUCCEED:
INSERT INTO Marks (mark_id, student_id, subject, score)
VALUES (1, 1, 'Math', 85);
-- Alice (student_id=1) exists
```

**Cascade Options:**
- `ON DELETE CASCADE`: Delete child records when parent is deleted
- `ON DELETE SET NULL`: Set child FK to NULL when parent is deleted
- `ON DELETE NO ACTION`: Prevent parent deletion if children exist (default)
- `ON UPDATE CASCADE`: Update child records when parent key changes

**🎯 Why Keys Matter:**
- **Primary Key** ensures each student is unique
- **Foreign Key** maintains referential integrity (can't add marks for non-existent student)
- Keys enable **JOINs** to combine related data
- The **key creates and enforces** the relationship between tables

---

## ⚠️ Part 9: Why Constraints Are Critical

### The Problem: No Constraints = Chaos

```sql
-- Table WITHOUT constraints
CREATE TABLE BadStudentTable
(
    STU_ID INT,
    STU_NAME VARCHAR(50),
    EMAIL NVARCHAR(100),
    STU_GPA DECIMAL(3,2)
);

-- ❌ All of these BAD inserts would succeed:
INSERT INTO BadStudentTable VALUES (NULL, NULL, NULL, NULL);  -- Everything NULL
INSERT INTO BadStudentTable VALUES (1, 'Alice', 'alice@email.com', 8.5);
INSERT INTO BadStudentTable VALUES (1, 'Bob', 'alice@email.com', 15.99);  
-- Duplicate ID, duplicate email, invalid GPA - all accepted!
```

**Problems Without Constraints:**
- 😱 Duplicate student IDs
- 😱 Missing required information (NULLs everywhere)
- 😱 Invalid data (GPA of 15.99 or -5.00)
- 😱 Duplicate emails
- 😱 No way to uniquely identify students

### The Solution: Proper Constraints

```sql
CREATE TABLE dbo.Student_demo_v2
(
    STU_ID INT PRIMARY KEY,                                    -- Must be unique and NOT NULL
    STU_NAME VARCHAR(50) NOT NULL,                             -- Required field
    STU_DOB DATE,
    EMAIL NVARCHAR(100) UNIQUE NOT NULL,                       -- No duplicate emails, required
    STU_PHONENO CHAR(10),
    STU_GPA DECIMAL(3,2) CHECK (STU_GPA BETWEEN 0 AND 10),    -- Valid GPA range
    STU_ENROLLMENTDATE DATETIME DEFAULT GETDATE()              -- Auto-timestamp
);
```

---

## 🛡️ Part 10: Complete Constraint Reference

### 1. PRIMARY KEY

**Purpose:** Uniquely identifies each row

```sql
-- Single column primary key
CREATE TABLE Students
(
    student_id INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Composite primary key
CREATE TABLE Enrollments
(
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id)
);
```

**Rules:**
- Only ONE primary key per table
- Automatically creates clustered index
- Cannot contain NULLs
- Cannot have duplicates

### 2. FOREIGN KEY

**Purpose:** Enforces relationships between tables

```sql
CREATE TABLE Marks
(
    mark_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    subject VARCHAR(50),
    score INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
```

### 3. NOT NULL

**Purpose:** Field must have a value

```sql
CREATE TABLE Employees
(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,        -- Required
    email NVARCHAR(100) NOT NULL,         -- Required
    phone VARCHAR(15)                     -- Optional (can be NULL)
);
```

### 4. UNIQUE

**Purpose:** No duplicate values allowed (NULLs permitted)

```sql
CREATE TABLE Users
(
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,          -- No duplicate usernames
    email NVARCHAR(100) UNIQUE NOT NULL,  -- No duplicate emails
    phone VARCHAR(15)                     -- Duplicates allowed
);
```

**UNIQUE vs PRIMARY KEY:**

| Feature | PRIMARY KEY | UNIQUE |
|---------|-------------|--------|
| NULLs allowed? | ❌ No | ✅ Yes (multiple NULLs OK) |
| How many per table? | Only 1 | Multiple |
| Creates index? | Yes (clustered) | Yes (non-clustered) |

### 5. CHECK

**Purpose:** Validates data against a condition

```sql
CREATE TABLE Products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),                    -- Must be positive
    stock INT CHECK (stock >= 0),                             -- Cannot be negative
    rating DECIMAL(2,1) CHECK (rating BETWEEN 1.0 AND 5.0),  -- 1.0 to 5.0 only
    status VARCHAR(20) CHECK (status IN ('Active', 'Inactive', 'Discontinued'))
);
```

**Common CHECK Patterns:**

```sql
-- Age validation
age INT CHECK (age >= 18 AND age <= 100)

-- Email format (basic)
email VARCHAR(100) CHECK (email LIKE '%@%.%')

-- Date range
birth_date DATE CHECK (birth_date < GETDATE())

-- GPA range
gpa DECIMAL(3,2) CHECK (gpa BETWEEN 0 AND 10)

-- Gender
gender CHAR(1) CHECK (gender IN ('M', 'F', 'O'))

-- Percentage
discount_percent DECIMAL(5,2) CHECK (discount_percent BETWEEN 0 AND 100)
```

### 6. DEFAULT

**Purpose:** Provides automatic value if none specified

```sql
CREATE TABLE Orders
(
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT GETDATE(),           -- Auto-timestamp
    status VARCHAR(20) DEFAULT 'Pending',            -- New orders start as 'Pending'
    priority INT DEFAULT 1,                          -- Default priority is 1
    is_active BIT DEFAULT 1                          -- Default to active
);
```

**Common DEFAULT Patterns:**

```sql
-- Timestamps
created_at DATETIME DEFAULT GETDATE()
modified_at DATETIME DEFAULT GETDATE()

-- Status fields
status VARCHAR(20) DEFAULT 'Active'
is_deleted BIT DEFAULT 0

-- Numeric defaults
quantity INT DEFAULT 1
version INT DEFAULT 1

-- String defaults
country VARCHAR(50) DEFAULT 'USA'
currency VARCHAR(3) DEFAULT 'USD'
```

---

## 🔍 Part 11: Practical Constraint Examples

### Building a Complete Student Table

```sql
CREATE TABLE dbo.Students_Complete
(
    -- Primary Key
    STU_ID INT PRIMARY KEY,
    
    -- Required fields
    STU_NAME VARCHAR(50) NOT NULL,
    STU_DOB DATE NOT NULL,
    
    -- Unique fields
    EMAIL NVARCHAR(100) UNIQUE NOT NULL,
    
    -- Optional with validation
    STU_PHONENO CHAR(10) CHECK (STU_PHONENO LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
    
    -- Numeric with range
    STU_GPA DECIMAL(4,2) CHECK (STU_GPA BETWEEN 0.00 AND 10.00),
    
    -- Auto-populated fields
    STU_ENROLLMENTDATE DATETIME DEFAULT GETDATE(),
    STU_STATUS VARCHAR(20) DEFAULT 'Active' 
        CHECK (STU_STATUS IN ('Active', 'Inactive', 'Graduated', 'Suspended')),
    
    -- Audit fields
    CREATED_DATE DATETIME DEFAULT GETDATE(),
    MODIFIED_DATE DATETIME DEFAULT GETDATE()
);
```

### Building a Marks Table with Relationships

```sql
CREATE TABLE dbo.Marks
(
    MARK_ID INT PRIMARY KEY,
    STU_ID INT NOT NULL,
    SUBJECT VARCHAR(50) NOT NULL,
    SCORE INT CHECK (SCORE BETWEEN 0 AND 100),
    EXAM_DATE DATE DEFAULT GETDATE(),
    
    -- Foreign Key to Students table
    FOREIGN KEY (STU_ID) REFERENCES dbo.Students_Complete(STU_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Composite unique (student can't have duplicate subject)
    UNIQUE (STU_ID, SUBJECT)
);
```

### Testing Constraints

```sql
-- ✅ Valid insert
INSERT INTO dbo.Students_Complete (STU_ID, STU_NAME, STU_DOB, EMAIL, STU_GPA)
VALUES (1, 'Alice Johnson', '2000-05-15', 'alice@university.edu', 8.75);

-- ✅ Valid marks insert
INSERT INTO dbo.Marks (MARK_ID, STU_ID, SUBJECT, SCORE)
VALUES (1, 1, 'Mathematics', 95);

-- ❌ Duplicate primary key
INSERT INTO dbo.Students_Complete (STU_ID, STU_NAME, STU_DOB, EMAIL)
VALUES (1, 'Bob Smith', '1999-03-20', 'bob@university.edu');
-- ERROR: PRIMARY KEY violation

-- ❌ Duplicate email
INSERT INTO dbo.Students_Complete (STU_ID, STU_NAME, STU_DOB, EMAIL)
VALUES (2, 'Charlie', '2001-07-10', 'alice@university.edu');
-- ERROR: UNIQUE constraint violation

-- ❌ Invalid GPA
INSERT INTO dbo.Students_Complete (STU_ID, STU_NAME, STU_DOB, EMAIL, STU_GPA)
VALUES (3, 'Diana', '2000-11-25', 'diana@university.edu', 12.50);
-- ERROR: CHECK constraint violation

-- ❌ Missing required field
INSERT INTO dbo.Students_Complete (STU_ID, STU_DOB, EMAIL)
VALUES (4, '1998-02-14', 'eve@university.edu');
-- ERROR: STU_NAME cannot be NULL

-- ❌ Foreign key violation
INSERT INTO dbo.Marks (MARK_ID, STU_ID, SUBJECT, SCORE)
VALUES (2, 999, 'Physics', 85);
-- ERROR: Student ID 999 doesn't exist

-- ❌ Duplicate subject for same student
INSERT INTO dbo.Marks (MARK_ID, STU_ID, SUBJECT, SCORE)
VALUES (3, 1, 'Mathematics', 88);
-- ERROR: UNIQUE constraint on (STU_ID, SUBJECT)
```

---

## 📋 Part 12: Verification and Management Queries

### View Data

```sql
-- View all students
SELECT * FROM dbo.Student_demo;

-- View with specific columns sorted by GPA
SELECT STU_ID, STU_NAME, EMAIL, STU_GPA 
FROM dbo.Student_demo
ORDER BY STU_GPA DESC;
```

### View Table Structure

```sql
-- Detailed table information
EXEC sp_help 'dbo.Student_demo';

-- View columns
SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Student_demo';
```

### View Constraints

```sql
-- All constraints on a table
SELECT * 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE TABLE_NAME = 'Student_demo';

-- Specific constraint types
SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_NAME = 'Student_demo'
  AND CONSTRAINT_TYPE = 'PRIMARY KEY';

-- Foreign key relationships
EXEC sp_fkey 'Student_demo';
```

### View Indexes

```sql
-- Indexes on table (PRIMARY KEY creates index automatically)
EXEC sp_helpindex 'dbo.Student_demo';
```

---

## 🎯 Part 13: Summary and Key Takeaways

### Schema Organization
✅ Schemas organize database objects logically (like folders)  
✅ `dbo` is the default schema  
✅ Use fully qualified names (`SchemaName.TableName`) for clarity in production  

### Data Types Selection
✅ `VARCHAR` for English text, `NVARCHAR` for international/multilingual  
✅ `CHAR(n)` for fixed-length data (phone numbers, codes)  
✅ `DECIMAL(p,s)` for precise numeric values (prices, GPA)  
✅ `DATE` for dates only, `DATETIME` for timestamps  

### INSERT Operations
✅ Can insert single or multiple rows in one statement  
✅ Missing columns use DEFAULT, NULL, or cause error  
✅ `GETDATE()` auto-populates current timestamp  

### Manual vs Automated Entry
✅ Manual INSERTs for learning, testing, and prototyping  
✅ Production systems use APIs, ETL pipelines, and integrations  
✅ OLTP systems (banking, e-commerce) have automated, high-volume inserts  

### SQL Server Architecture
✅ **SQL Server** = database engine (stores and processes data)  
✅ **SSMS** = GUI client tool (connects to and manages SQL Server)  
✅ Multiple tools and applications can connect to same SQL Server instance  

### ER Models & Relationships
✅ ER models show entities (tables) and their relationships  
✅ Relationship types: One-to-One (1:1), One-to-Many (1:M), Many-to-Many (M:N)  
✅ Cardinality defines how many records relate  
✅ Dependency: child tables depend on parent tables  

### Keys Create Relationships
✅ **Primary Key** = unique identifier in parent table (no NULLs, no duplicates)  
✅ **Foreign Key** = reference to parent's primary key in child table  
✅ **Common column** (the key) physically links tables together  
✅ Keys enforce referential integrity automatically  

### Constraints Are Essential
✅ **PRIMARY KEY**: Unique identifier, cannot be NULL, only one per table  
✅ **FOREIGN KEY**: Enforces relationships, supports CASCADE options  
✅ **NOT NULL**: Makes field mandatory  
✅ **UNIQUE**: No duplicates allowed (but NULLs are OK)  
✅ **CHECK**: Validates data against business rules  
✅ **DEFAULT**: Auto-fills values when not provided  

### Best Practices
✅ Always define PRIMARY KEY on every table  
✅ Use FOREIGN KEY to enforce relationships  
✅ Apply NOT NULL to required fields  
✅ Use CHECK constraints for business rule validation  
✅ Set DEFAULT for auto-populated fields (timestamps, status)  
✅ Document your schema and constraints  

---

## 🎓 Next Steps

1. **Practice creating tables with ALL constraint types**
2. **Design a multi-table system** (Students ↔ Courses ↔ Enrollments)
3. **Experiment with constraint violations** to understand error messages
4. **Learn JOINs** to query related tables together
5. **Study UPDATE and DELETE** operations with constraints
6. **Explore indexes** and their impact on query performance

---

## 📌 Quick Reference Card

```sql
-- Complete production-ready table template
CREATE TABLE TableName
(
    -- Primary Key
    ID INT PRIMARY KEY,
    
    -- Required fields
    Name VARCHAR(50) NOT NULL,
    CreatedDate DATETIME NOT NULL,
    
    -- Unique fields
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Username VARCHAR(50) UNIQUE,
    
    -- Validated fields
    Age INT CHECK (Age >= 18 AND Age <= 100),
    GPA DECIMAL(4,2) CHECK (GPA BETWEEN 0 AND 10),
    Status VARCHAR(20) CHECK (Status IN ('Active', 'Inactive', 'Pending')),
    Price DECIMAL(10,2) CHECK (Price > 0),
    
    -- Auto-populated fields
    EnrollmentDate DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1,
    Priority INT DEFAULT 1,
    
    -- Foreign Key
    CategoryID INT NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Audit fields
    CreatedBy VARCHAR(50) DEFAULT SYSTEM_USER,
    ModifiedDate DATETIME DEFAULT GETDATE()
);
```

---

## Part 14: PK, FK & the Triangle Relationship — MS SQL Data Constraints

---

### What Are We Learning?

Three things the instructor emphasized:

1. A table has a **Primary Key (PK)** — its own identity
2. A table can have a **Foreign Key (FK)** — a link to another table
3. **One column can be both PK and FK simultaneously** — *"Very very important"* (instructor's words)

And when three tables reference each other in a loop — that is called a **Triangle Relationship**.

---

### The Three Tables

#### 👤 Customer Table

| C_id (PK) | Name  | Address |
|-----------|-------|---------|
| 1         | Ram   | Delhi   |
| 2         | Shyam | Kolkata |

- `C_id` → **Primary Key** — unique identity of each customer
- No FK in this table — Customer is the **root/parent** table
- Every other table ultimately traces back to Customer

> **Note:** The instructor pointed at `C_id` and said *"what if this was also a FK?"* — that was a hypothetical to introduce the concept, not saying Customer actually has a FK here.

---

#### 📦 Order Table

| O_id (PK) | Name  | Qty | Amount | C_id (FK) |
|-----------|-------|-----|--------|-----------|
| 10        | Apple | 1   | 115    | 1         |
| 11        | Book  | 1   | 100    | 2         |

- `O_id` → **Primary Key** of Order table
- `C_id` → **Foreign Key** referencing `Customer(C_id)`
- The FK value `1` and `2` must exist in `Customer.C_id` — they do ✔
- Meaning: Order 10 belongs to Ram, Order 11 belongs to Shyam

> **FK Rule:** The child column (`C_id` in Order) must have the **same column name, same datatype, and values that already exist** in the parent table (`C_id` in Customer). That shared column is what creates the link.

---

#### 🧾 Items Table

| It_id (PK) | Name     | Price | C_id (FK) | O_id (FK + PK) |
|------------|----------|-------|-----------|----------------|
| 1001       | Pen      | 10    | 1         | 10             |
| 1002       | Notebook | 50    | 2         | 11             |

- `It_id` → **Primary Key** (own identity of Items row)
- `C_id` → **FK only** — references `Customer(C_id)`
- `O_id` → **FK + PK** — references `Order(O_id)` AND is part of the composite PK
- Composite PK = `(It_id + O_id)` together — neither alone is enough

---

### Why O_id is Both FK and PK

| Question | Answer |
|----------|--------|
| Who am I in my own table? | Identified by `It_id + O_id` together → **PK role** |
| Who do I belong to in another table? | `O_id` points to `Order(O_id)` → **FK role** |

Same column, two responsibilities. The instructor confirmed:
> *"A key column can be a primary key and foreign key. Very very important."*

---

### Can a Table Have More Than One PK?

**No.** A table can only have **one Primary Key**.

But that one PK can be made of **multiple columns** — called a **Composite Primary Key**.

```
Items Composite PK = (It_id + O_id)
```

| It_id | O_id | Unique? |
|-------|------|---------|
| 1001  | 10   | ✔ unique combination |
| 1001  | 11   | ✔ unique combination |
| 1002  | 10   | ✔ unique combination |

`It_id` alone repeating = allowed. `O_id` alone repeating = allowed.
But the **pair** must always be unique — that is the composite PK.

---

### The Triangle Relationship

```
Customer ───────────────► Order
    ▲                      /
     \                    /
      \                  /
       \  C_id (FK)     /  O_id (FK + PK)
        \              /
         \            /
          \          /
           \        ▼
              Items
```

Reading the arrows:

| Arrow | Meaning |
|-------|---------|
| Customer ──► Order | `C_id` in Order is a FK referencing Customer — every order belongs to a customer |
| Order ──► Items | `O_id` in Items is a FK referencing Order — every item belongs to an order |
| Items ──► Customer | `C_id` in Items is a FK referencing Customer — item also directly links to customer |

All three paths close the loop — that is the **triangle**. That is why the instructor said *"it could be a triangle."*

---

### Normal Chain vs Triangle — The Difference

#### Normal Chain (Normalized Design)

```
Items → Order → Customer
```

Items only has `O_id` as FK. To find the customer of an item, you join through Order. `C_id` is NOT stored in Items — you derive it. This is clean **3NF design**.

```sql
-- Find customer of item 1001
SELECT c.Name
FROM Items i
JOIN Orders o ON i.O_id = o.O_id
JOIN Customer c ON o.C_id = c.C_id
WHERE i.It_id = 1001;
```

#### Triangle Design (As in the Image)

```
Items → Customer  (direct, via C_id)
Items → Order     (via O_id, which is also part of PK)
Order → Customer  (via C_id)
```

Items stores `C_id` directly — shortcut to Customer without going through Order.

```sql
-- Find customer of item 1001 — direct, no middle join needed
SELECT c.Name
FROM Items i
JOIN Customer c ON i.C_id = c.C_id
WHERE i.It_id = 1001;
```

---

### The Hidden Risk of Triangle Design

Suppose someone inserts this row into Items:

| It_id | Name | Price | C_id | O_id |
|-------|------|-------|------|------|
| 1003  | Pen  | 10    | **1** | **11** |

- `C_id = 1` → Ram exists in Customer ✔
- `O_id = 11` → Order 11 exists in Orders ✔
- But Order 11 belongs to `C_id = 2` (Shyam) ✗

**Contradiction:** Item says it belongs to Ram, but the Order it references belongs to Shyam. Both FKs pass SQL validation individually — SQL cannot catch this inconsistency automatically.

> This is the core risk of triangle/redundant FK design. The same fact is stored in two places and they can silently disagree.

---

### SQL — Both Versions

#### Normalized (recommended)

```sql
CREATE TABLE Customer (
  C_id    INT           PRIMARY KEY,
  Name    VARCHAR(50),
  Address VARCHAR(100)
);

CREATE TABLE Orders (
  O_id    INT           PRIMARY KEY,
  Name    VARCHAR(50),
  Qty     INT,
  Amount  DECIMAL(10,2),
  C_id    INT           NOT NULL,
  FOREIGN KEY (C_id) REFERENCES Customer(C_id)
);

-- Only O_id as FK — C_id derived via Orders → Customer
CREATE TABLE Items (
  It_id  INT           NOT NULL,
  Name   VARCHAR(50),
  Price  DECIMAL(10,2),
  O_id   INT           NOT NULL,
  PRIMARY KEY (It_id, O_id),
  FOREIGN KEY (O_id) REFERENCES Orders(O_id)
);
```

#### Triangle version (as shown in image)

```sql
CREATE TABLE Items (
  It_id  INT           NOT NULL,
  Name   VARCHAR(50),
  Price  DECIMAL(10,2),
  C_id   INT           NOT NULL,
  O_id   INT           NOT NULL,
  PRIMARY KEY (It_id, O_id),                    -- composite PK
  FOREIGN KEY (C_id) REFERENCES Customer(C_id), -- C_id is FK only
  FOREIGN KEY (O_id) REFERENCES Orders(O_id)    -- O_id is FK + part of PK
  -- ⚠ No constraint ensures C_id matches the C_id of the linked Order
);
```

---

### Key Concepts Summary

| Concept | Meaning |
|---------|---------|
| **PK (Primary Key)** | Uniquely identifies each row. Cannot be NULL or duplicate. One per table. |
| **FK (Foreign Key)** | References a PK in another table. Must share column name, datatype, and valid values. |
| **Composite PK** | One PK made of two or more columns. The combination must be unique, not each column alone. |
| **FK + PK on same column** | A column that references a parent table (FK) and is also part of the child table's identity (PK). Very common in junction/child tables. |
| **Triangle Relationship** | Three tables referencing each other in a closed loop — each table connected to both others. |
| **Redundancy Risk** | Same fact stored in two places — can contradict without SQL catching it automatically. |

---

### Interview Answers

**Q: Can a table have more than one Primary Key?**
> No. Only one PK per table. But it can be a **composite key** — made of multiple columns whose combination is unique.

**Q: Can a column be both PK and FK?**
> Yes. PK identifies the row within its own table. FK references a row in another table. Same column can do both. Common in child/junction tables where the parent's ID becomes part of the child's identity.

**Q: What is a triangle relationship in databases?**
> When three tables reference each other in a closed loop — A references B, B references C, and C (or a third table) also references A directly. It creates redundancy because the same relationship is stored more than once, introducing risk of inconsistency that SQL cannot automatically prevent.

**Q: Why does the Items table have both C_id and O_id as FK?**
> In normalized design, Items should only have `O_id` as FK — the customer is reachable via `Items → Order → Customer`. Adding `C_id` directly creates a triangle dependency. Both FKs validate individually in SQL but their combination can be logically inconsistent. Acceptable only when items need a direct customer link independent of any order.

> A Primary Key is unique and enforces uniqueness. It can be a composite key (multiple columns). A Primary Key column can also act as a Foreign Key in another table (or in the same table for self-referencing relationships). It cannot be NULL. In SQL Server, it creates a clustered index by default unless a clustered index already exists or you explicitly define it as nonclustered. It uniquely identifies each record in a table, helps create relationships between tables, and enforces data integrity and consistency.