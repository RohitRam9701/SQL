use newbatch30
GO

CREATE SCHEMA College;
go

create table College.Student_demo
(
    stu_ID int,
    stu_Name varchar(50),
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)
);

create table dbo.Student_demo
(
    stu_ID int,
    stu_Name varchar(50),
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)
);

create table dbo.Student_demo1231
(
    stu_ID int,
    stu_Name varchar(50),
    stu_address varchar(50),
    stu_DOB date,
    stu_email nvarchar(50)
);