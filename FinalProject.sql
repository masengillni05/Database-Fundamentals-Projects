/*
-----------------------------------------------------------------------------
Programmer's Name: Nicholas Masengill and Mason Fairchild
Course: CSCI 2020 Section Number: 201
Creation Date: 04/28/2025    Date of Last Modification: 04/28/2025
E-mail Address: masengill@etsu.edu fairchildm@.etsu.edu
-----------------------------------------------------------------------------
Purpose -
 Deliverable 4 - Create tables, insert data, update and delete for final project
-----------------------------------------------------------------------------
Identifier dictionary -
 CustomerID - Primary Key for Customers
 SupplierID - Primary Key for Suppliers
 ProductID - Primary Key for Products
 OrderID - Primary Key for Orders
-----------------------------------------------------------------------------
Notes and Assumptions -
 Standard Oracle SQL syntax is used. All primary and foreign keys are explicitly named.
-----------------------------------------------------------------------------
*/
-- DROP TABLE Statements 

DROP TABLE OrderDetails CASCADE CONSTRAINTS;
DROP TABLE Orders CASCADE CONSTRAINTS;
DROP TABLE Products CASCADE CONSTRAINTS;
DROP TABLE Customers CASCADE CONSTRAINTS;
DROP TABLE Suppliers CASCADE CONSTRAINTS;

-- CREATE TABLE Statements

CREATE TABLE Suppliers (
    SupplierID NUMBER(5),
    Name VARCHAR2(100) NOT NULL,
    ContactInfo VARCHAR2(255),
    ProductsProvided VARCHAR2(255),
    CONSTRAINT pk_Suppliers PRIMARY KEY (SupplierID)
);

CREATE TABLE Customers (
    CustomerID NUMBER(5),
    BusinessName VARCHAR2(100) NOT NULL,
    ContactPerson VARCHAR2(100),
    Address VARCHAR2(255),
    PhoneNumber VARCHAR2(20),
    Email VARCHAR2(100),
    CONSTRAINT pk_Customers PRIMARY KEY (CustomerID)
);

CREATE TABLE Products (
    ProductID NUMBER(5),
    Name VARCHAR2(100) NOT NULL,
    Description VARCHAR2(255),
    Price NUMBER(10,2) NOT NULL,
    StockQuantity NUMBER(5),
    Category VARCHAR2(50),
    SupplierID NUMBER(5),
    CONSTRAINT pk_Products PRIMARY KEY (ProductID),
    CONSTRAINT fk_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
);

CREATE TABLE Orders (
    OrderID NUMBER(5),
    CustomerID NUMBER(5),
    OrderDate DATE,
    ShippingAddress VARCHAR2(255),
    TotalAmount NUMBER(10,2),
    CONSTRAINT pk_Orders PRIMARY KEY (OrderID),
    CONSTRAINT fk_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderID NUMBER(5),
    ProductID NUMBER(5),
    Quantity NUMBER(5),
    PricePerItem NUMBER(10,2),
    CONSTRAINT pk_OrderDetails PRIMARY KEY (OrderID, ProductID),
    CONSTRAINT fk_OrderDetails_Orders FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    CONSTRAINT fk_OrderDetails_Products FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);

-- INSERT Test Data

INSERT INTO Suppliers VALUES (1, 'OfficeTech Supply Co.', '123-456-7890', 'Monitors, Printers');
INSERT INTO Suppliers VALUES (2, 'ElectroGoods Inc.', '987-654-3210', 'Laptops, Keyboards');

INSERT INTO Customers VALUES (1, 'TechPro Office Solutions', 'Jane Smith', '123 Main St, Tech City', '555-1234', 'jane@techpro.com');
INSERT INTO Customers VALUES (2, 'Innovative Systems LLC', 'Bob Johnson', '456 Business Rd, Innovation Town', '555-5678', 'bob@innovsys.com');

INSERT INTO Products VALUES (1, 'Dell Monitor', '27-inch 4K Monitor', 299.99, 50, 'Monitor', 1);
INSERT INTO Products VALUES (2, 'HP Printer', 'Wireless Color Printer', 199.99, 30, 'Printer', 1);
INSERT INTO Products VALUES (3, 'Lenovo Laptop', 'ThinkPad X1 Carbon', 1299.99, 20, 'Laptop', 2);
INSERT INTO Products VALUES (4, 'Logitech Keyboard', 'Wireless Keyboard', 49.99, 100, 'Keyboard', 2);

INSERT INTO Orders VALUES (1, 1, TO_DATE('2025-04-01','YYYY-MM-DD'), '123 Main St, Tech City', 499.98);
INSERT INTO Orders VALUES (2, 2, TO_DATE('2025-04-05','YYYY-MM-DD'), '456 Business Rd, Innovation Town', 1349.98);

INSERT INTO OrderDetails VALUES (1, 1, 1, 299.99);
INSERT INTO OrderDetails VALUES (1, 2, 1, 199.99);
INSERT INTO OrderDetails VALUES (2, 3, 1, 1299.99);
INSERT INTO OrderDetails VALUES (2, 4, 1, 49.99);

-- UPDATE Statements

UPDATE Products
SET Price = 279.99
WHERE ProductID = 1;

-- DELETE Statements

-- First delete a child record 
DELETE FROM OrderDetails
WHERE OrderID = 1 AND ProductID = 2;

-- Then delete the parent record 
DELETE FROM Products
WHERE ProductID = 2;
