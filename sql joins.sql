use niha;
create table customer(cutomer_id int primary key,customer_name varchar(50));
create table order2(order_id int, product varchar(50), cutomer_id int, foreign key(customer_id)references customer(customer_id));
use niha;
select* from order3;
select * from customer1;
create table customer1(customer_id int primary key,customer_name varchar(50));
create table order3(order_id int, product varchar(50), customer_id int, foreign key(customer_id)references customer1(customer_id));
insert into customer1 values(101, "Aysha");
insert into customer1 values(102, "Inaara"),(103, "hala"),(104, "heba"),(105,"aza");
insert into order3 value(1,"laptop",101),(2,"phone",102),(3,"fan",103),(4,"speaker",104),(5,"ipad",105);
select order3.order_id,order3.product,customer1.customer_name from customer1 inner join order3 on customer1.customer_id=order3.customer_id;
select order3.order_id,order3.product,customer1.customer_name from customer1 left join order3 on customer1.customer_id=order3.customer_id;
select order3.order_id,order3.product,customer1.customer_name from customer1 right join order3 on customer1.customer_id=order3.customer_id;
select order3.order_id,order3.product,customer1.customer_name from customer1 left join order3 on customer1.customer_id=order3.customer_id
union
select order3.order_id,order3.product,customer1.customer_name from customer1 right join order3 on customer1.customer_id=order3.customer_id;
select order3.order_id,order3.product,customer1.customer_name from customer1 cross join order3; 
