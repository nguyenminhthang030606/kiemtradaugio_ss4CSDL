create database ShopManager ;
use ShopManager ;

create table Categories(
	category_id varchar(100) primary key,
    category_name varchar(100)not null
);

create table Products(
	product_id varchar(100) primary key,
    product_name varchar(100) not null,
    price decimal (18,2),
    stock int,
    category_id varchar (100),
	foreign key (category_id) references Categories(category_id)
);
insert into Categories (category_id, category_name) values
('1', 'Điện tử'),
('2', 'Thời trang');
insert into Products (product_id, product_name, price, stock, category_id) values
('P01', 'iPhone 15', 25000000, 10, '1'),
('P02', 'Samsung S23', 20000000, 5, '1'),
('P03', 'Áo sơ mi nam', 500000, 50, '2'),
('P04', 'Giày thể thao', 1200000, 20, '2');
update Products 
set price = '26000000'
where product_id = 'P01';
update Products 
set stock = stock + 10
where category_id = '1';
delete from Products
where product_id = 'P04'
and product_id is not null;
set sql_safe_updates = 0;
delete from Products 
where price < '1000000';
select * from Categories;
select * from Products;