create database if not exists library_project2;
use library_project2;

create table branch (
branch_id varchar(10),
manager_id varchar(10),
branch_address varchar(20),
contact_no varchar(15));

alter table branch
modify column branch_id varchar(10) primary key;

create table books (
isbn varchar(20),
book_title varchar(60),
category varchar(25),
rental_price float,
status varchar(10),
author varchar(35),
publisher varchar(40));

alter table books
modify column isbn varchar(20) primary key;

create table employees (
emp_id varchar(10),
emp_name varchar(30),
position varchar(20),
salary int,
branch_id varchar(10)); -- fk

alter table employees
modify column emp_id varchar(10) primary key;

create table members (
member_id varchar(10) primary key,
member_name varchar(40),
member_address varchar(40),
reg_date date);

create table issued_status (
issued_id varchar(10) primary key,
issued_member_id varchar(10), -- fk
issued_book_name varchar(60), 
issued_date	date,
issued_book_isbn varchar(20), -- fk
issued_emp_id varchar(10)); -- fk

create table return_status (
return_id varchar(10) primary key,
issued_id varchar(10), -- fk
return_book_name varchar(60),
return_date date,
return_book_isbn varchar(20)); -- fk

-- ADD FOREIGN KEYS

alter table issued_status
add foreign key (issued_member_id)
references members(member_id);

alter table issued_status
add foreign key (issued_book_isbn)
references books(isbn);

alter table issued_status
add foreign key (issued_emp_id)
references employees(emp_id);

alter table employees
add foreign key (branch_id)
references branch(branch_id);

alter table return_status
add foreign key (issued_id)
references issued_status(issued_id);

alter table return_status
add foreign key (return_book_isbn)
references books(isbn);

-- CHECK ALL TABLES

select * from books;
select * from branch;
select * from employees;
select * from issued_status;
select * from members;
select * from return_status;

-- PROJECT TASKS

-- Task 1. Create a New Book Record  "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"

insert into books value(
"978-1-60129-456-2", "To Kill a Mockingbird","Classic",6.00,"yes","Harper Lee","J.B. Lippincott & Co.");

-- Task 2. Update an Existing Member's Address

update members
set member_address = "32T Oak Land"
where member_id= "C102";

-- Task 3: Delete the record with issued_id = 'IS121' from the issued_status table.

delete from issued_status
where issued_id = "IS121";

-- Task 4: Select all books issued by the employee with emp_id = 'E101'.

select *
from issued_status
where issued_emp_id= "E101";

-- Task 5: List Members Who Have Issued More Than One Book 

select issued_emp_id, count(*) as n0_of_issued
 from issued_status
group by issued_emp_id
having count(*) > 1;

-- Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**

create table book_cnt as
select b.isbn, b.book_title, count(ist.issued_id) as no_issued
from books b
join issued_status ist
on b.isbn=ist.issued_book_isbn
group by b.isbn, b.book_title;

select * from book_cnt;

-- Task 7. Retrieve All Books in a Specific Category

select * from books
where category='Children';

-- Task 8: Find Total Rental Income by Category

select b.category,sum(b.rental_price)
from books b
join issued_status ist
on b.isbn=ist.issued_book_isbn
group by b.category;

-- Task 9: List Employees with Their Branch Manager's Name and their branch details:

SELECT 
    e1.emp_id,
    e1.emp_name,
    e1.position,
    e1.salary,
    b.*,
    e2.emp_name as manager
FROM employees as e1
JOIN 
branch as b
ON e1.branch_id = b.branch_id    
JOIN
employees as e2
ON e2.emp_id = b.manager_id;

-- Task 10. Create a Table of Books with Rental Price Above a Certain Threshold

create table expensive_books as
select * from books
where rental_price > 7;

select * from expensive_books;

-- Task 11: Retrieve the List of Books Not Yet Returned

select * from issued_status ist
left join
return_status rs
on ist.issued_id=rs.issued_id
where rs.return_id is null;