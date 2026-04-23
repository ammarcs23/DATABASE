create database shop;

use shop;

create table product(
productid int primary key AUTO_INCREMENT,
productname varchar(40),
productdescription text,
price decimal(10,2),
stock int,
category varchar(45)
);


CREATE TABLE Customer (
CustomerID INT PRIMARY KEY AUTO_INCREMENT, 
CustomerName VARCHAR(100) NOT NULL,
Email VARCHAR(100) UNIQUE NOT NULL,
PhoneNumber VARCHAR(15),
Address TEXT
);


CREATE TABLE ProductOrder (
OrderID INT PRIMARY KEY AUTO_INCREMENT, 
CustomerID INT NOT NULL, 
ProductID INT NOT NULL, 
Quantity INT NOT NULL,
OrderDate DATE NOT NULL,
TotalAmount DECIMAL(10, 2) NOT NULL,

 FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
ON DELETE CASCADE 
ON UPDATE CASCADE,
FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
ON DELETE RESTRICT 
ON UPDATE CASCADE
);