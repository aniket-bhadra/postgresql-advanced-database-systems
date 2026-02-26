create table customers(
	cust_id serial primary key,
	cust_name varchar(150) not null
);

create table orders(
	ord_id serial primary key,
	ord_date date not null,
	price numeric not null,
	cust_id integer not null,
	foreign key(cust_id) references
	customers(cust_id)
);



insert into customers (cust_name) values
('Raju'),('Sham'),('Baburao'), ('kartik');


insert into orders (ord_date,cust_id,price)
VALUES
('2024-01-01', 1, 250.00),
('2024-01-15', 1, 300.00),
('2024-02-01', 2, 150.00),
('2024-03-01', 3, 450.00),
('2024-04-04', 2, 550.00);

select * from customers as c inner join orders
as o on c.cust_id=o.cust_id ;

select * from orders;
select * from customers;

select c.cust_name,count(ord_id),sum(o.price) from customers as c inner join orders as o on c.cust_id=o.cust_id group by c.cust_name;
 