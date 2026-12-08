-- Question 1
-- What is the product name(s) of the most expensive products?
SELECT ProductName FROM northwind.products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM northwind.products);

-- Question 2
-- What is the order id, shipping name and shipping address of all orders shipped via "Federal Shipping"?
SELECT OrderID, ShipName, ShipAddress FROM northwind.orders
WHERE ShipVia = (SELECT ShipperID FROM northwind.shippers WHERE CompanyName = "Federal Shipping");