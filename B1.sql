create database B1;
use B1;
drop database B1;
create table product (
    product_id int auto_increment primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int not null,
    status enum('active', 'inactive') not null
);

insert into product (product_name, price, stock, status) values
('ao thun nam basic', 199000, 50, 'active'),
('ao so mi trang', 299000, 40, 'active'),
('quan jean nam xanh', 499000, 30, 'active'),
('quan tay nu den', 459000, 25, 'active'),
('ao khoac hoodie', 650000, 20, 'active'),
('vay nu cong so', 1020000, 15, 'inactive'),
('ao polo nam', 350000, 35, 'active');

select *
from product;

select *
from product
where status = 'active';

select *
from product
where price > 1000000;

select *
from product
where status = 'active'
order by price asc;