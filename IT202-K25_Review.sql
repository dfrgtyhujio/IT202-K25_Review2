-- ngày 1
create database shop_management;
use shop_management;

create table customers (
    customer_id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15),
    address varchar(255),
    customer_type enum('normal', 'vip') default 'normal'
);

create table products (
    product_id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(50),
    price decimal(15, 2) not null,
    stock int default 0
);

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('completed', 'cancelled') default 'completed',
    foreign key (customer_id) references customers(customer_id)
);

create table order_details (
    order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int not null,
    total_price decimal(15, 2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into customers (full_name, phone, address, customer_type) values
    ('nguyễn minh tâm', '0903123456', 'hcm', 'vip'),
    ('phạm thanh sơn', '0912987654', 'hà nội', 'vip'),
    ('lê thị hồng hạnh', '0988111222', 'đà nẵng', 'normal'),
    ('trần hoàng bách', '0945333444', 'cần thơ', 'normal'),
    ('vũ bảo nam', '0355666777', 'hải phòng', 'normal'),
    ('đỗ thùy chi', '0322888999', 'hải phòng', 'normal'),
    ('hoàng quốc anh', '0707123321', 'hà nội', 'normal');

insert into products (product_name, category, price, stock) values
    ('điện thoại iphone 15 pro', 'điện tử', 28000000, 50),
    ('laptop dell xps 13', 'điện tử', 32000000, 20),
    ('tai nghe sony wh-1000xm5', 'điện tử', 8500000, 15),
    ('áo thun cotton', 'thời trang', 250000, 100),
    ('quần jean nam', 'thời trang', 550000, 80),
    ('giày thể thao btis', 'thời trang', 890000, 40),
    ('bàn làm việc gỗ', 'nội thất', 1200000, 10),
    ('ghế xoay văn phòng', 'nội thất', 950000, 25),
    ('đèn học để bàn', 'nội thất', 300000, 30),
    ('radio cassette cổ', 'điện tử', 500000, 0),
    ('cocacola 330ml', 'nước giải khát', 15000, 100),
    ('trà xanh không độ', 'nước giải khát', 12000, 50);

insert into orders (customer_id, order_date, status) values
    (1, '2024-03-10', 'completed'),
    (2, '2024-03-11', 'completed'),
    (3, '2024-03-12', 'completed'),
    (4, '2024-03-13', 'completed'),
    (5, '2024-03-14', 'cancelled');

insert into order_details (order_id, product_id, quantity, total_price) values
    (1, 1, 1, 28000000),
    (1, 2, 1, 32000000),
    (1, 4, 2, 500000),
    (2, 3, 1, 8500000),
    (2, 5, 1, 550000),
    (3, 1, 1, 28000000),
    (3, 6, 2, 1780000),
    (3, 7, 1, 1200000),
    (4, 8, 3, 2850000),
    (4, 9, 2, 600000),
    (5, 1, 1, 28000000),
    (5, 2, 1, 32000000);

update products set stock = stock - 5 where product_id = 1;


-- ngày 2

-- 1. lấy sản phẩm nước giải khát
select * from products 
where category = 'nước giải khát' 
and price between 10000 and 50000 
and stock > 0;

-- 2. khách họ nguyễn hoặc ở hà nội
select * from customers 
where full_name like '%nguyễn%' 
or address like '%hà nội%';

-- 3. tổng quan đơn hàng
select 
    o.order_id as ma_don,
    o.order_date as ngay_mua, 
    o.status as trang_thai, 
    c.full_name as ten_khach_hang
from orders as o
join customers as c on o.customer_id = c.customer_id
order by o.order_date desc;

-- 4. in biên lai
select 
    c.full_name, 
    o.order_date, 
    p.product_name, 
    od.quantity, 
    p.price as don_gia
from customers as c
join orders as o on c.customer_id = o.customer_id
join order_details as od on o.order_id = od.order_id
join products as p on od.product_id = p.product_id;

-- 5. khách hàng chưa mua hàng bao giờ
select c.*
from customers as c
left join orders as o on c.customer_id = o.customer_id
where o.order_id is null;