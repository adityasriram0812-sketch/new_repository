use skillected;

show tables;

select * from customers
where country <> "Germany" and country <> "UK";

-- default where, (and, or not), in, between

select * from customers
where country between "spain" and "usa";


select * from customers
order by country asc limit 20 offset 5;

select * from products
order by price desc limit 1 offset 1;

-- aggregate functions (min, max, avg, count, sum)

select sum(avg(salary)) from employees;

select round(avg(salary)) from employees;

select min(salary) from employees;

select max(salary) from employees;

select count(salary) as count_sal from employees;

select salary+bonus as "total salary" from employees;

select * from products;

select ProductID, ((price - discount) *  1.18) as priceaftergst from products;

-- simple case statement (only for equality checks

select price,
CASE price
when 20 then "Low"
when 30 then "Medium"
when 40 then "High"
else "unsure"
END
from products;


-- searched case statement (both equality and inequalities allowed)

select price,
CASE
when price < 20 then "Low"
when price = 20 then "Medium"
when price > 20 then "High"
END
from products;

-- like function (pattern matching)




use skillected;
show tables;

-- return a column of distinct countries from the table "customers" 

select distinct country from customers;

create table listofpeople(
name varchar(50),
age int);

insert into listofpeople (name, age) values 
(null, null),
("Person G", 23),
(null, 21),
("Person X", 19);

-- partition by: similar to order by but creates a partition of the table so each partition starts with row 1
-- Rows within the same partition are in ascending order of the other column(s)

-- rank function vs dense_rank function: rank skips numbers after a tie whereas dense_rank does not.

select *,
rank() over (order by age desc) as rankk
from listofpeople;

-- ntile function: divides all rows into n groups / buckets. Percentile is ntile with n = 100.

-- lead function: gives next row in the table based on offset (the interval) and default (if there's no more rows)

-- union function: combines results of two commands. By default it removes duplicates, whereas union all keeps them.

-- date function

select curdate();
select curtime();
select now();
select current_timestamp();

create table dummy(
id int primary key auto_increment,
name varchar(50),
login_time timestamp default current_timestamp);

desc dummy;
insert into dummy (name) values ("Person A");
select * from dummy;
insert into dummy (name) values ("Person B");
select * from dummy;
select * from employee_dates;

select emp_name,
year(join_date) as join_year,
month(join_date) as join_year,
day(oin_date) as join_date
from employee_dates; -- you have to create the required tables to test this code out

select emp_name,
datediff(curdate(), join_date) as total_days
from employee_dates; -- same here, you have to create the required tables first

select timestampdiff(year, "2002-06-08", "2026-01-16") as diff_year;
select timestampdiff(month, "2002-06-08", "2026-01-16") as diff_month;

select emp_name,
timestampdiff(year, join_date, curdate() as diff_year),
timestampdiff(year, join_date, curdate() as diff_year),
timestampdiff(year, join_date, curdate() as diff_year)
from employee_dates;

select date_add("2026-02-15", interval 15 day) as next_10_days;

select * from employee_dates;

select emp_name,
date_add(join_date, interval 6 month) as confirm
from employee_dates;

select extract(day from curdate());
select extract(hour from curtime());

select date_format(curdate(), '%D-%M-%Y') as new_format;

-- inner join

use joinn;
create table customer(
c_id int primary key,
customername varchar(50) not null,
city varchar(50));

show tables;
insert into customer(id, customername, city) values 
(1, "Person A", "Mumbai"),
(2, "Person B", "Pune"),
(3, "Person C", "Nagpur"),
(4, "Person D", "Pimpri");

select * from customer;

create table orderr(
o_id int primary key,
c_id int not null,
product varchar(50),
amount int);

insert into orderr (o_id, c_id, product, amount) values
(101, 1, "TV", 50000),
(102, 2, "Phone", 67000),
(131, 3, "Headphone", 10000),
(104, 4, "Book", 2000),
(105, 10, "Biryani", 500);

select * from orderr;
select * from customer;

-- subquery (also known as inner query or nested query)

create table employees (
my_id int primary key,
emp_name varchar(50),
department varchar(50),
salary int);

insert into employees values
(1, "Ali", "IT", 50000),
(2, "Sara", "IT", 40000),
(3, "John", "IT", 30000),
(4, "Neha", "IT", 35000),
(5, "Jean", "IT", 20000);

update employees
set salary = 20000 where my_id = 5;

-- scalar subquery ( = , >, <, >=, <=, <>)

select * from employees
where salary > (select salary from employees where my_id = 2);

-- multiple-row subquery (in, any, all)

select * from employees
where salary > all (select salary from employees where my_id = 2);

-- correlated subquery (below query returns the top earner of each department)

select * from employees as e
where salary = (select max(salary) from employees where department = e.department);


-- view (creates a virtual table, NOT physical data)

create view salary_status as
select *,
case
when salary >= 70000 then "High"
when salary >= 50000 and salary < 70000 then "Medium"
else "Low"
end as salary_categroy
from employees;

-- group by (sorts tabular data based on certain columns)
-- rollup (an extension of group by that also generates subtotals and a grand total)

use skillected;

select count(country) from customers
where country = "germany";

-- VERY IMPORTANT: order of operations: from, where, select, group by, having, order, limit / offset


use skillected;

-- list number of customers for each country

select Country, count(CustomerID) as number_of_customers from customers
group by Country;

-- list number of customers in each country sorted highest to lowest

select Country, count(CustomerID) as number_of_customers from customers
group by country
order by number_of_customers desc;

-- list the number of orders sent by each shipper (using left join)

select s.ShipperName, count(o.OrderID) from shippers as s
left join 
orders as o
on s.ShipperID = o.ShipperID
group by ShipperName;

-- list number of customers in each country, only include countries with more than 5 customers

select Country, count(CustomerID) as number_of_customers from customers
group by country
having number_of_customers > 5
order by number_of_customers asc;

-- list the employees that have registered more than 10 orders

select e.FirstName, e.LastName, count(o.OrderID) as number_of_orders from employees as e
inner join
orders as o
on e.EmployeeID = o.EmployeeID
group by FirstName, LastName
having number_of_orders > 10
order by number_of_orders asc; -- only for making sure there's no mistakes, otherwise it's not necessary


-- list the employees 'Davolio', or 'Fuller' and their total orders
select e.FirstName, e.LastName, count(o.orderID) as total_orders from employees as e
inner join
orders as o
on e.EmployeeID = o.EmployeeID
group by e.FirstName, e.LastName
having e.LastName = "Davolio" or e.LastName = "Fuller";

-- joins practice

select * from customers as c
right join orders as o
on c.CustomerID = o.CustomerID;












