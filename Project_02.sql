-- Library Management System Project 2

--Creating table Branch

create table branch(
	branch_id varchar(10) primary key,
	manager_id varchar(10),
	branch_address varchar(55),
	contact_no varchar(10)
);

-- Creating table Employee

create table employee(
	emp_id varchar(10) primary key,
	emp_name varchar(25),
	position varchar(25),
	salary int,
	branch_id varchar(25) -- FK
)


-- creating table book

create table book(
	isbn varchar(30) primary key,			
	book_title	varchar(75),	
	category	varchar (15),
	rental_price	float,
	status	varchar(15),
	author	varchar(35),		
	publisher	varchar(50)	
);


-- creating table member

create table members(

	member_id varchar(20) Primary Key,
	member_name varchar(35),
	member_address	varchar(75),
	reg_date Date
);


--creating table Issued Status


create table issued_status(

	issued_id varchar(10) primary key,
	issued_member_id varchar(10), 		--FK
	issued_book_name	varchar(75),
	issued_date Date,
	issued_book_isbn varchar(25), 		--FK
	issued_emp_id varchar(10)
);


--creating table return status


create table return_status(
	return_id	varchar(10) primary Key,
	issued_id	varchar(10),
	return_book_name varchar(75),
	return_date Date,
	return_book_isbn varchar(20)

)



-- Foreign Key 

alter table issued_status
add constraint f


