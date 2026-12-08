-- Question 1
-- What is the product name(s) of the most expensive products?
SELECT ProductName FROM northwind.products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM northwind.products);