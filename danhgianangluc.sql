create database SalesManagementdb;
-- drop database SalesManagementdb;
use SalesManagementdb;

create table products(
	id int primary key auto_increment,
    product_name varchar(255) not null,
    manufacturer varchar(255) not null,
    price decimal(18,2) not null check (price > 0),
    stock int unsigned not null default 0
);

create table customers(
	id int primary key auto_increment,
	customer_name varchar(255) not null,
	email varchar(255) not null unique,
    phone varchar(15),
    address varchar(528) not null
    );
    
create table orders(
	id int primary key auto_increment,
    created_date timestamp default current_timestamp,
    sumary decimal(18,2) default 0,
    customer_id int not null,
    foreign key (customer_id) references customers(id) on delete cascade
);

create table order_detail(
	order_id int,
    product_id int,
    unique(order_id, product_id),
    quantity int not null,
    price decimal(18,2) not null,
	foreign key (order_id) references orders(id),
	foreign key (product_id) references products(id)
);

alter table orders
add order_description varchar(255);

alter table products
change manufacturer nha_san_xuat varchar(255);

drop table order_detail, orders;

insert into products (product_name, nha_san_xuat, price, stock)  values
('Laptop Dell XPS 13', 'Dell', 12000000, 10),
('iPhone 15 Pro', 'Apple', 18000000, 15),
('Samsung Galaxy S23', 'Samsung', 22000000, 20),
('Tai nghe Sony WH-1000XM5', 'Sony', 8000000, 25),
('MacBook Air M2', 'Logitech', 2500000, 30);

insert into customers(customer_name, email, phone, address) values
('Nguyen Van A', 'vana@gmail.com', '0901234567', 'Ho Chi Minh'),
('Tran Thi B', 'thib@gmail.com', '0912345678', 'Ha Noi'),
('Le Van C', 'vanc@gmail.com', '0923456789', 'Da Nang'),
('Pham Thi D', 'thid@gmail.com', '0934567890', 'Can Tho'),
('Hoang Van E', 'vane@gmail.com', '0945678901', 'Hai Phong');

insert into orders(customer_id, sumary) values
(1, 60000000),
(2, 28000000),
(3, 22000000),
(1, 8000000),
(4, 2500000);

insert into order_detail (order_id, product_id, quantity, price ) values
(1, 1, 1, 32000000),
(1, 2, 1, 28000000),
(2, 2, 1, 28000000),
(3, 3, 1, 22000000),
(4, 4, 1, 8000000);

update products
set price = price * 1.1
where nha_san_xuat = 'Apple' and id >0; 

delete from customers
where phone = null and id >0; 

select * from products
where price between 10000000 and 20000000;

