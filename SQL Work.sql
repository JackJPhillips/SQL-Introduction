SELECT * 
FROM northwind.categories; 							-- Basic select statement

SELECT *
FROM categories; 									-- northwind prefix is not needed when schema is attached like in this exercise

SELECT FirstName, LastName, BirthDate 
FROM employees;
SELECT CustomerName, Address, City 
FROM customers; 									-- Selecting specific columns from two different tables

SELECT DISTINCT Country					
FROM Customers;										-- Finding distinct values in a column

SELECT COUNT(DISTINCT Country)
FROM customers;										-- Count will find the number rather than listing the distinct values

SELECT *
FROM customers
WHERE City = 'London';								-- Customers based in London

SELECT Count(CustomerID)
FROM customers
WHERE Country = 'USA';								-- Number of customers based in USA

SELECT *
FROM customers
WHERE CustomerID >= 15;								-- Customers who have a ID of 15 or above

SELECT *
FROM Order_details
WHERE Quantity < 3;									-- Orders where less than 3 items where ordered

SELECT *
FROM employees
WHERE BirthDate > '1960-01-01'; 					-- Employees that were born after 01-01-1960

SELECT *
FROM customers
WHERE Country != 'USA';								-- Customers not in the USA

SELECT * 
FROM customers
WHERE Country = 'Germany' AND City = 'Berlin';		-- Multiple filters

SELECT * 
FROM customers
WHERE Country = 'Germany' AND NOT City = 'Berlin';	-- Excluding some results using AND OR NOT

SELECT *
FROM customers
WHERE Country = 'UK' AND City = 'London';

SELECT *
FROM customers
WHERE Country = 'UK' OR Country = 'USA';

SELECT *
FROM products
WHERE Price < 5 AND ProductID > 10;

SELECT * FROM Customers
ORDER BY Country;									-- Sorting values, naturally ASC

SELECT * FROM Customers
ORDER BY Country DESC;								-- Adding DESC for decending order

SELECT * FROM Customers
ORDER BY Country, CustomerName;						-- Order by country then name, ASC and DESC can be placed within for both

SELECT *
FROM customers
WHERE Country = 'USA'
ORDER BY CustomerName;

SELECT * 
FROM Customers
LIMIT 3;											-- Limit will only show that many rows from table

SELECT * 
FROM Customers
WHERE Country = 'Germany'
ORDER BY City
LIMIT 3;											-- Other examples with filtering and sorting involved

SELECT *
FROM products
WHERE PRICE > 20
ORDER BY Price DESC
LIMIT 10;

SELECT *
FROM customers
WHERE City = 'London'
ORDER BY CustomerName
LIMIT 3;

SELECT min(price)									-- Calculations are also possible
FROM products;
 
SELECT max(price)
FROM products;
 
SELECT avg(price)
FROM products;
 
SELECT sum(price)
FROM products;
 
SELECT * 
FROM customers
WHERE CustomerName LIKE 'a%';						-- Customers starting with a

SELECT * 
FROM customers
WHERE CustomerName LIKE '%a';						-- Customers ending with a

SELECT * 
FROM customers
WHERE CustomerName LIKE '%j%';						-- Customer name containing j anywhere

SELECT * 
FROM customers
WHERE CustomerName LIKE 'a_%';						-- Names that start with a but have at least one more character
													-- '_' is wildcard and is a way of denoting a character in this function

SELECT *
FROM suppliers
WHERE Country LIKE '%land%';						-- Examples

SELECT *
FROM employees
WHERE FirstName LIKE '_n%';

SELECT *
FROM shippers
WHERE ShipperName LIKE '%Express%';

SELECT * 
FROM Customers
WHERE Country IN ('UK', 'USA', 'Germany');			-- Another type of or filtering based on one column	

SELECT * 
FROM Customers
WHERE Country NOT IN ('UK', 'USA', 'Germany');		-- Opposite results

SELECT * FROM Customers
WHERE Country IN (SELECT Country FROM Suppliers);	-- Sub Query example

SELECT * 
FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM orders);-- This is finding all info from customers table whos ID also appears in the orders table

SELECT * 
FROM Products
WHERE Price BETWEEN 10 AND 20;						-- Between operator example

SELECT orders.OrderID, customers.CustomerID, 
customers.CustomerName
FROM orders
INNER JOIN customers
ON orders.CustomerID = customers.CustomerID;		-- JOIN example pulling only specific columns, inner join just pulls complete values from both tables
													-- RIGHT AND LEFT can be used in order to keep full results from the corresponding table
													-- CROSS JOIN will keep all data from both tables but multiply the rows of the table
                                                    
SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders 
ON Customers.CustomerID = Orders.CustomerID
ORDER BY orders.OrderID;							-- Values with no match will show Null values

SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
where orders.orderid is null
ORDER BY orders.OrderID;							-- Here shows how NULL can be used to filter results

SELECT count(*) AS NumberOfCustomers, Country
FROM customers
GROUP BY Country
ORDER BY NumberOfCustomers DESC;					-- In order to group aggregated data with other table results it is done like this

SELECT Shippers.ShipperName, COUNT(Orders.OrderID) AS NumberOfOrders 
FROM Orders
LEFT JOIN Shippers 
ON Orders.ShipperID = Shippers.ShipperID
GROUP BY ShipperName;								-- More complex but shows what can be done to transform the data

SELECT p.ProductName, sum(Quantity) as totalquantity
FROM products as p
JOIN order_details AS od
ON p.ProductID = od.ProductID
GROUP BY p.ProductName; 							-- Another example showing total number of quantity for each product

SELECT p.ProductName, sum(Quantity) AS totalquantity
FROM products AS p
JOIN order_details AS od
ON p.ProductID = od.ProductID
WHERE p.productname LIKE "%choco%"
GROUP BY p.ProductName;								-- Total number of quantity for certain product
 
SELECT p.ProductName, SUM(od.Quantity * p.Price) AS TotalSales
FROM Order_Details AS od
JOIN Products AS p 
ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSales DESC;							-- Total sales by product

SELECT e.EmployeeID, e.FirstName, e.LastName, count(o.OrderID) AS Orders
FROM employees AS e
JOIN orders AS o
ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID
ORDER BY Orders DESC;								-- Number of orders each employee has handled