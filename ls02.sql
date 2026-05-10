/*
Do trong đoạn code chưa có phần logic để lọc dữ liệu mà chỉ có limit 5 nên hệ thống sẽ ngẫu nhiên hiển thị 5 quán trong csdl mà không màng tới ngày tạo
*/

create database session05_02;
use session05_02;

create table restaurants (
    restaurant_id int primary key auto_increment,
    restaurant_name varchar(50) not null,
    district varchar(50),
    address text,
    rating float,
    created_at date
);

insert into restaurants (restaurant_id, restaurant_name, district, address, rating, created_at)
values 
    (1, 'a', 'Quận 1', 'abc', 5.0, '2024-01-01'),
    (2, 'b', 'Quận 3', 'abc', 1.0, '2024-02-01'),
    (3, 'c', 'Quận 3', 'abc', 5.0, '2024-03-01'),
    (4, 'd', 'Quận 1', 'abc', 2.0, '2024-04-01');


select restaurant_name, district, address, rating, created_at
from restaurants
order by created_at desc
limit 5;
