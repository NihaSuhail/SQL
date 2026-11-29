use niha;
select*from products;
select*from orders;
desc products;
alter table products add primary key (product_id);
alter table orders add constraint foreign key (product_id) references products (product_id);
desc orders;
#Q1. For each city, display the city name and the total number of orders placed from that city. Show
  #the result in a way that makes it easy to compare the city
  select city, count(order_id) as Total_number_of_orders from orders group by city order by Total_number_of_orders desc;
  #Q2. Display the order ID, customer name, product name, product category, quantity, and order date
   #for every order.
select orders.order_id, orders.customer_name, products.product_name, orders.quantity, orders.order_id from orders inner join products on orders.order_id=products.product_id;
#Q3. Display every product along with its product name and the number of times it appears in the
#orders table. Products that have never been ordered should also appear in the result.
select products.product_id,products.product_name,count(orders.order_id)as total_orders from products left join orders on products.product_id=orders.order_id group by products.product_id, products.product_name;
#Q4. Display each order ID, customer name, quantity, and a new column named Quantity Group. In
#that column, show “Small” for orders with a quantity of 1, “Medium” for quantities from 2 to 3, and
#“Large” for quantities greater than 3.
select order_id, customer_name,quantity, case when quantity=1 then "small" when quantity between 2 and 3 then "medium" when quantity>3 then "large" end as quantity_group from orders;
#Q5. Display each order ID, customer name, order status, and a new column named Order Progress.
#In the new column, show “Completed” for delivered orders, “In Transit” for shipped orders, “Waiting”
#for pending orders, and “Not Processed” for cancelled orders.
select order_id,customer_name,order_status, case when order_status = 'Delivered' THEN 'Completed'WHEN order_status = 'Shipped' THEN 'In Transit'WHEN order_status = 'Pending' THEN 'Waiting' WHEN order_status = 'Cancelled' THEN "Not Processed' END AS Order Progress FROM orders;