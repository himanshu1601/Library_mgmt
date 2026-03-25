
-- Task 13: Identify Members with Overdue Books
-- Write a query to identify members who have overdue books (assume a 30-day return period).
-- Display the member's_id, member's name, book title, issue date, and days overdue.

select * from members;
select * from issued_status;
select *  from book;
select * from return_status;


SELECT ist.issued_member_id,
		m.member_name, 
		bk.book_title,
		ist.issued_date,
		--rst.return_date,
		Current_date - ist.issued_date as Over_due_Days
from members as m 
join issued_status as ist
on 
ist.issued_member_id = m.member_id
JOIN
book as bk
on bk.isbn = ist.issued_book_isbn
Left join 
return_status as rst
on 
rst.issued_id = ist.issued_id
where rst.return_date is null
	AND 
	(Current_date - ist.issued_date) >30

order by 1



--Task 14: Update Book Status on Return
--         Write a query to update the status of books in the books table to "Yes" 
--		   when they are returned (based on entries in the return_status table).

select * from return_status;
select * from book
where isbn ='978-0-307-58837-1';

select * from issued_status;


create or REPLACE procedure add_return_record(p_return_id varchar(10), p_issued_id varchar(10), p_book_quality varchar(15))
LANGUAGE plpgsql
AS $$

DECLARE
	v_isbn VARCHAR(50);
	v_book_name Varchar(80);
	

Begin

	insert into return_status(return_id,issued_id,return_date,book_quality)
	values(p_return_id,p_issued_id,Current_date,p_book_quality);

	select 
	issued_book_isbn, issued_book_name
	INTO
	v_isbn, v_book_name 
	from issued_status
	where issued_id= p_issued_id;
	
	update book
	set status = 'yes'
	where isbn = v_isbn;

	Raise notice 'Thanks for returning the book: %', v_book_name;

END
$$

call add_return_record()

-- Testing function add_return_record

select * from book
where isbn ='978-0-307-58837-1';


select * from issued_status
where issued_book_isbn ='978-0-307-58837-1';

select * from return_status
where issued_id = 'IS135';

--Calling function

call add_return_record ('RS138', 'IS135', 'Good');



-- Task 15: Branch Performance Report Create a query that generates a performance report for each branch, 
-- 			showing the number of books issued, the number of books returned, and the total revenue generated from book rentals.



select * from book;
select * from issued_status;
select * from branch;
select * from employee;
select * from return_status;

create table branch_report
AS
select branch.branch_id,
branch.manager_id,
count(ist.issued_id) as total_book_issued,
count(rst.return_id) as total_book_return,
SUM (book.rental_price) as total_revenue
from 
	issued_status as ist
	join 
	employee as emp
	on emp.emp_id= ist.issued_emp_id
	JOIN
	branch 
	on branch.branch_id = emp.branch_id
	join 
	book 
	on book.isbn = ist.issued_book_isbn
	left join 
	return_status as rst
	on rst.issued_id = ist.issued_id

group by 1,2;

-- Task 16: CTAS: Create a Table of Active Members Use the CREATE TABLE AS (CTAS) statement to create a new table 
-- 			active_members containing members who have issued at least one book in the last 2 months.

select * from members;
select * from issued_status;

create table active_members
as
select members.*, ist.issued_date from members
join 
issued_status as ist 
on 
ist.issued_member_id = members.member_id
where issued_date >= current_date - Interval '2 month';

select * from active_members;  


-- Task 17: Find Employees with the Most Book Issues Processed 
-- 			Write a query to find the top 3 employees who have processed the most book issues. 
-- 			Display the employee name, number of books processed, and their branch.

select * from employee;
select * from book;
select * from issued_status;

select e.emp_name,br.*,
count(ist.issued_id) as no_book_issued
from 
issued_status as ist
join 
employee as e
on e.emp_id=ist.issued_emp_id
join 
book as b
on b.isbn= ist.issued_book_isbn
join 
branch as br
on br.branch_id = e.branch_id
group by 1,2
order by no_book_issued DESC
LIMIT 3;



-- Task 19: Stored Procedure Objective: Create a stored procedure to manage the status of books in a library system. 
-- 			Description: Write a stored procedure that updates the status of a book in the library based on its issuance. 
-- 			The procedure should function as follows: The stored procedure should take the book_id as an input parameter. 
-- 			The procedure should first check if the book is available (status = 'yes'). If the book is available, 
-- 			it should be issued, and the status in the books table should be updated to 'no'. If the book is not available (status = 'no'), 
-- 			the procedure should return an error message indicating that the book is currently not available.

select * from book;
select * from issued_status;

create or replace PROCEDURE add_issued_book(p_issued_id varchar(10), p_issued_member_id varchar(10),
											p_issued_book_isbn varchar(25), p_issued_emp_id varchar(10))
LANGUAGE plpgsql
AS $$

Declare
 	v_status varchar(10);
	 
Begin

	select status
	INTO
	v_status
	from book
	where isbn=p_issued_book_isbn;

	IF v_status = 'yes' Then 
		Insert into issued_status(issued_id,issued_member_id,issued_date,issued_book_isbn, issued_emp_id)
		Values(p_issued_id, p_issued_member_id,Current_date, p_issued_book_isbn , p_issued_emp_id);

		Update book
 			Set status = 'NO'
 		Where isbn = p_issued_book_isbn;
		
		Raise Notice 'Book record added succesfully for book isbn : % ', p_issued_book_isbn;
	 
	ELSE
		Raise Notice 'Sorry Book is not Available : %', p_issued_book_isbn;
	END IF;

END;
$$

SELECT * from issued_status;

CALL add_issued_book('IS155', 'C108', '978-0-553-29698-2', 'E104');
CALL add_issued_book('IS156', 'C109', '978-0-7432-7357-1', 'E105');
select * from book;















