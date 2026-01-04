create database B2;
use B2;

create table customers (
    customer_id int auto_increment primary key,
    full_name varchar(255) not null,
    email varchar(255) not null,
    city varchar(255) not null,
    status enum('active', 'inactive') not null
);

insert into customers (full_name, email, city, status) values
('nguyen dinh son', 'son@gmail.com', 'tp.hcm', 'active'),
('phan thuan thanh', 'thanh@gmail.com', 'ha noi', 'active'),
('nguyen duc anh', 'anh@gmail.com', 'da nang', 'inactive'),
('nguyen viet trung', 'trung@gmail.com', 'tp.hcm', 'active'),
('dinh quang huy', 'huy@gmail.com', 'ha noi', 'inactive');

select *
from customers;

select *
from customers
where city = 'tp.hcm';

select *
from customers
where status = 'active'
  and city = 'ha noi';

select *
from customers
order by full_name asc;