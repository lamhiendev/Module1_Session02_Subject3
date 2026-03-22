CREATE DATABASE SalesDB;

CREATE SCHEMA sales;

set search_path to sales;

create table Customers(
	customer_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar unique not null,
	phone varchar
);

create table Products(
	product_id serial primary key,
	product_name varchar(100) not null,
	price numeric(10,2) not null,
	stock_quantity bigint not null
);

create table Orders(
	order_id serial primary key,
	customer_id serial references Customers(customer_id),
	order_date date not null
);

create table OrdersItems(
	order_item_id serial not null,
	order_id serial references Orders(order_id),
	product_id serial references Products(product_id),
	quantity int check(quantity >= 1)
);