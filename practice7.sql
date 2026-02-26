select c.cust_name, count(o.ord_id),sum((p.price*bi.quantity)) from billing_items as bi 
inner join products as p on bi.p_id=p.p_id 
inner join orders as o on bi.ord_id=o.ord_id
inner join customers as c on o.cust_id=c.cust_id group by c.cust_name;


select* from billing_items;


select c.cust_name,p.p_name,p.price,bi.quantity, (bi.quantity*p.price) as total_price from billing_items as bi
inner join orders as o on bi.ord_id=o.ord_id
inner join products as p on p.p_id= bi.p_id
inner join customers as c on c.cust_id=o.cust_id;


select p.p_name,sum(p.price*b.quantity) from billing_items as b 
inner join orders as o on b.ord_id=o.ord_id
inner join products as p on b.p_id= p.p_id
inner join customers as c on c.cust_id=o.cust_id group by p.p_name;


select * from products;
select * from orders;
select * from customers;
select * from billing_items;



select * from billing_info;













create view v1 as
SELECT
o.ord_id,
c.cust_name,
o.ord_date,
p.p_name,
p.price,
oi.quantity,
(oi.quantity*p.price) AS total_price
FROM billing_items oi
JOIN
products as p ON oi.p_id=p.p_id
JOIN
orders as o ON o.ord_id=oi.ord_id
JOIN
customers as c ON o.cust_id=c.cust_id;




select * from v1;











select * from v1;




SELECT COALESCE(p_name, 'TOTAL'), SUM(total_price) from
v1
GROUP BY ROLLUP (p_name) order by SUM(total_price);