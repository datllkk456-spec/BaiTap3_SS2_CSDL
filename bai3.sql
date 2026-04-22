-- create database shop_db;
use shop_db;

create Table Customers (
	customerID INT primary key,
    customerName varchar(100) not null
);
-- SELECT * FROM Customers;

create table orders (
	orderID int primary key,
    orderDate date default (CURRENT_DATE),
    totalAmount decimal(10, 2) not null,
    customerID int not null,
    constraint fk_orders_Customers
		foreign key (CustomerID)
        references Customers(CustomerID)
);

-- SELECT * FROM orders;

-- DROP TABLE IF EXISTS orders;
-- DROP TABLE IF EXISTS Customers;
