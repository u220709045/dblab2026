-- INSERT
use company;
-- Q1. Insert a new category called 'Electronics'.
INSERT into Categories (CategoryName, Description)
VALUES ('Electronics', 'Electronic Devices');


-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT into Suppliers (SupplierID, SupplierName, ContactName, Address, City, PostalCode, Country, Phone)
VALUES (30,'Tech Supplies','null','null','null','null','Germany','null');


-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, ShipperID)
VALUES ('10445', (SELECT CustomerID FROM Customers WHERE CustomerName= 'Alfreds Futterkiste'), 1, CURDATE(), 3);

Select * from company.Orders where OrderID = 10445;

-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE  Customers
SET Country = 'Sweden', City = 'Stockholm'
WHERE CustomerName = 'Around the Horn' AND CustomerID = 4;

select CustomerID, CustomerName, City, Country from Customers where CustomerID = 4;

-- Q5. Increase the price of all products in the Dairy Products category by 100%.

UPDATE Products
Set Price = Price * 2
WHERE CategoryID = (SELECT CategoryID from Categories where CategoryName = 'Dairy Products');

Select ProductID, ProductName, Price FROM Products WHERE CategoryID = (SELECT CategoryID from Categories where CategoryName = 'Dairy Products');

-- DELETE

-- Q6. Delete the category 'Electronics'.
SET SQL_SAFE_UPDATES = 0;
DELETE FROM Categories
WHERE CategoryName = 'Electronics';
Select * from Categories;


-- Q7. Delete orders for CustomerID = 69.
SELECT CustomerID, CustomerName, City, Country
From Customers where CustomerID = 69;

SELECT o.OrderID, o.OrderDate, COUNT(OrderDetails.OrderDetailID) AS DetailRows
FROM Orders o
join OrderDetails ON OrderDetails.OrderID = o.OrderID
WHERE o.CustomerID = 69
group by o.OrderID, o.OrderDate;

DELETE OrderDetails FROM OrderDetails
join Orders o ON OrderDetails.OrderID = o.OrderID
Where o.CustomerID = 69;

DELETE FROM Orders WHERE CustomerID = 69;

DELETE FROM Customers WHERE CustomerID=69;
