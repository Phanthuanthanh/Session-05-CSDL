create database B3;
use B3;

create table orders (
    order_id int auto_increment primary key,
    customer_id int not null,
    total_amount decimal(10,2) not null,
    order_date date not null,
    status enum('pending', 'completed', 'cancelled') not null
);

insert into orders (customer_id, total_amount, order_date, status) values
(1, 3200000, '2025-01-05', 'completed'),
(2, 7500000, '2025-01-10', 'completed'),
(3, 1200000, '2025-01-12', 'pending'),
(4, 9800000, '2025-01-15', 'completed'),
(5, 4500000, '2025-01-18', 'cancelled'),
(1, 6100000, '2025-01-20', 'completed'),
(2, 2300000, '2025-01-22', 'pending');


select *
from orders
where status = 'completed';

select *
from orders
where total_amount > 5000000;

select *
from orders
order by order_date desc
limit 5;

select *
from orders
where status = 'completed'
order by total_amount desc;
