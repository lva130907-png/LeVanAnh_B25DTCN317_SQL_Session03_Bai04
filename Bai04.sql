CREATE DATABASE SESSION03_BAI04;
USE SESSION03_BAI04;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES
	('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
	('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
	('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
	('Lê Văn C', '2024-01-05', 850000, 'Completed');

CREATE TABLE ORDERS_HISTORY(
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20)
);

INSERT INTO ORDERS_HISTORY
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status
FROM ORDERS
WHERE Status = 'Canceled';

DELETE FROM ORDERS 
WHERE Status = "Canceled" AND OrderID > 0 ;