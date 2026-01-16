-- 1. Top 3 customers based on orders
select
c.first_name,
c.last_name,
sum(o.total_amount) as total_order
from customers as c
join orders as o on o.customer_id = c.customer_id
group by c.first_name, c.last_name
order by total_order desc
limit 3;

-- 2. average order value for each customers
select
c.first_name,
c.last_name,
avg(o.total_amount) as average_order
from customers as c
join orders as o on o.customer_id = c.customer_id
group by c.first_name, c.last_name
order by average_order ;

-- 3. employees with >4 resolved ticket support
select
e.first_name,
e.last_name,
count(s.ticket_id) 
from employees as e
join supporttickets as s on s.employee_id = e.employee_id
group by e.first_name, e.last_name
having count(s.ticket_id) > 4 ;

-- 4.produk yang belum pernah dipesan
select
p.product_name
from products p
left join orderdetails od on od.product_id = p.product_id
where od.order_id is null;

-- 5. total revenue 
select
sum(quantity * unit_price)
from orderdetails;

-- 6. harga rata rata tiap kategori produk
with cte_avg_price as (
	select category,
    avg(price) as rata_rata
    from products
    group by category
)
	select * from cte_avg_price
    where rata_rata > 500;

-- 7. pelanggan yang pernah order melebihi 1000
select * from customers 
where customer_id in
	(select customer_id
	from orders
	where total_amount > 1000);