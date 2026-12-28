-- SQL Server (MS SQL) version
-- Drops the table if it exists, creates it, and inserts sample rows.
IF OBJECT_ID(N'dbo.students', N'U') IS NOT NULL
    DROP TABLE dbo.students;

CREATE TABLE dbo.students (
    id INT IDENTITY(1,1) PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL UNIQUE,
    
    [name] VARCHAR(50) NOT NULL,
    [place] VARCHAR(100) NOT NULL,
    [contact] VARCHAR(20) NOT NULL,
    age INT NOT NULL,
    grade VARCHAR(10) NOT NULL
);

INSERT INTO dbo.students (student_id, [name], [place], [contact], age, grade) VALUES
('S001', 'Alice Johnson', 'New York', '123-456-7890', 20, 'A'),
('S002', 'Bob Smith', 'Los Angeles', '234-567-8901', 22, 'B'),
('S003', 'Charlie Brown', 'Chicago', '345-678-9012', 21, 'A'),
('S004', 'David Wilson', 'Houston', '456-789-0123', 23, 'C'),
('S005', 'Eve Davis', 'Phoenix', '567-890-1234', 20, 'B');

select * from students where age = 20; -- * is used to select all columns from the students table where the age is greater than 18.

update students set grade = 'A' where age = 23; -- Updates the grade to 'A' for all students with age 23
update students set grade = 'B' where age = 21; -- Updates the grade to 'B' for all students with age 21

UPDATE students
SET name = 'Charlie Brown', place = 'Los Angeles'
WHERE student_id = 'S002' and 
name = 'Bob Smith'; -- Updates the place to 'Los Angeles' for the student with student_id 'S002'

Delete from students where student_id = 'S004'; -- Deletes the record of the student with student_id 'S004' from the students table.; -- End of delete operation