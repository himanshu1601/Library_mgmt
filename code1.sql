select * from book;
select * from branch;
select * from employee;
select * from issued_status;
select * from return_status;
select * from members;


-- CRUD Operations

--  Task 1. Create a New Book Record -- "978-1-60129-456-2', 'To Kill a Mockingbird', 
--          'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"


insert into book(isbn, book_title, category, rental_price, status, author, publisher)
VALUES ('978-1-60129-456-2', 'To Kill a Mockingbird','Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')


--  Task 2: Update an Existing Member's Address
UPDATE members
Set member_address = '125 Main St'
WHERE member_id= 'C101'
select * from members;


-- Task 3: Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

delete from issued_status
where issued_id ='IS121';


-- Task 4: Retrieve All Books Issued by a Specific Employee 
-- Objective: Select all books issued by the employee with emp_id = 'E101'.

select * from employee;
select * from issued_status;

select issued_book_name from issued_status
where issued_emp_id ='E101'


--Task 5: List Members Who Have Issued More Than One Book
-- Objective: Use GROUP BY to find members who have issued more than one book.


select * from issued_status;
select issued_emp_id, 
	count(issued_id) as total_books_issued
from issued_status
group by issued_emp_id
Having count (issued_id)> 1



-- CTAS (Create Table As Select)
--Task 6: Create Summary Tables: Used CTAS to generate new tables based on query results - 
--        each book and total book_issued_cnt**

select book_title from book
group by (book_title);

select * from issued_status;
select issued_book_name from issued_status
group by issued_book_name


create table book_count 
as 
select b.isbn, 
		b.book_title,
		count(ist.issued_id) as no_issued
from book as b
join 
issued_status as ist
on ist.issued_book_isbn = b.isbn
group by 1, 2;


select * from book_count;


--Data Analysis & Findings
--The following SQL queries were used to address specific questions:
--Task 7. Retrieve All Books in a Specific Category:

select * from book;

select book_title from book
where category = 'Classic';


-- Task 8: Find Total Rental Income by Category:

select * from book;
select * from issued_status;

select  category, SUM(rental_price), count(*)
from book as b
join issued_status as ist
on ist.issued_book_isbn = b.isbn
group by 1


-- Task 9: List Members Who Registered in the Last 180 Days:

select * from members
where reg_date >= current_date - interval '180 days';

insert into members (member_id, member_name, member_address, reg_date)
values ('165', 'Harsh', 'Delhi', '2026-03-07'), ('155', 'Disa', 'Chennai', '2026-03-17' )


-- Task 10:List Employees with Their Branch Manager's Name and their branch details:

select * from branch;
select * from employee;

select e1.*,
		b.manager_id,
		e2.emp_name as manager
		
from employee as e1
join
branch as b
on e1.branch_id = b.branch_id
join employee as e2
on  e2.emp_id=b.manager_id


-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold:

create table expensive_book
AS
select * from book 
where rental_price > 7;

select * from expensive_book

-- Task 12: Retrieve the List of Books Not Yet Returned

select * from book;
select * from return_status;

select *, rst.*
from issued_status as ist
Left join
return_status as rst
on rst.issued_id= ist.issued_id
where rst.return_id is Null














