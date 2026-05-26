create table department (id int primary key, name varchar(20));

create table employee
(id int primary key, name varchar(20), doj date, phone varchar(20),
city varchar(20), age int, salary float, deptID int,
constraint fk_deptID foreign key(deptID) references department(id));

INSERT INTO department (id, name) VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

INSERT INTO employee (id, name, doj, phone, city, age, salary, deptId) VALUES
(1, 'Amit Sharma', '2022-01-15', '9876543210', 'Mumbai', 30, 50000, 2),
(2, 'Priya Verma', '2021-03-20', '9123456780', 'Pune', 28, 45000, 1),
(3, 'Rahul Patil', '2020-07-10', '9988776655', 'Nagpur', 35, 60000, 3),
(4, 'Sneha Joshi', '2023-02-05', '9090909090', 'Mumbai', 26, 40000, 2),
(5, 'Vikas Gupta', '2019-11-25', '9812345678', 'Delhi', 40, 70000, 3),
(6, 'Neha Kulkarni', '2022-06-18', '9765432109', 'Pune', 29, 48000, 1),
(7, 'Rohit Singh', '2021-09-30', '9345678901', 'Bangalore', 32, 55000, 2),
(8, 'Anjali Mehta', '2020-12-12', '9234567890', 'Ahmedabad', 27, 42000, 1),
(9, 'Karan Malhotra', '2018-04-22', '9111222333', 'Delhi', 38, 75000, 3),
(10, 'Pooja Desai', '2023-08-01', '9001122334', 'Surat', 25, 39000, 2);


select * from department;
select * from employee;


-- view: reflection of table with minimum columns

-- way to get id, name, and salary of employee
select id, name, salary from employee;
-- create view for the same
create view employeeView as select id, name, salary from employee;
select * from employee;
select * from employeeView;

-- change salary of id 1 to 55000 in employeeView
update employeeView set salary = 55000 where id = 1;
select * from employeeView;
select * from employee;

-- employee, employee name, department name

create view employeeDepartment as
select e.id, e.name as employee_name, d.name as dept_name 
from employee e
inner join department d 
on e.deptId = d.id
order by id asc;

select * from employeeDepartment;


-- show department wise employee count

create view employeecountbyDepartment as
select d.name as department, count(e.id) as employee_count
from department d
inner join employee e
on d.id = e.deptID
group by d.name;

select * from employeecountbyDepartment;


-- create view that has only HR employees: filtered view
-- show employees that work in HR department

create view HR_dept as
select e.id, e.name as emp_name, d.name as dept_name
from employee e
inner join department d
on d.id = e.deptID
where d.name = "HR";

select * from HR_dept;




