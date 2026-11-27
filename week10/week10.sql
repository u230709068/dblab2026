
-- 1) Shows the customer locations.

CREATE VIEW view_customer_locations AS
SELECT CustomerName, Country
FROM Customers;

SELECT * FROM view_customer_locations;


-- 2) Total quantity ordered for each product.

CREATE VIEW view_product_quantity AS
SELECT p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;

SELECT * FROM view_product_quantity;


-- 3) Countries With the Most Customers.

CREATE VIEW view_country_customers AS
SELECT Country, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country;

SELECT * FROM view_country_customers
ORDER BY TotalCustomers DESC;


-- 4) Orders with Shipper Information.

CREATE VIEW view_order_shippers AS
SELECT o.OrderID, o.OrderDate, s.ShipperName
FROM Orders o
JOIN Shippers s ON o.ShipperID = s.ShipperID;

SELECT * FROM view_order_shippers;
