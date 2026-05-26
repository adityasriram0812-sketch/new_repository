create table customers (
order_id int primary key, 
name varchar(20),
phone int,
address varchar(20));

create table orders (
id int primary key,
items varchar(20),
price int);

