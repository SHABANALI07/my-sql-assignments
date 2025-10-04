

--Exercise 9: Compute the Running Total of Purchases per Customer
--Exercise:

--For each customer and their orders, show the following:

--customer_id – the ID of the customer.
--full_name – the full name of the customer.
--order_id – the ID of the order.
--order_date – the date of the order.
--total_amount – the total spent on this order.
--running_total – the running total spent by the given customer.
--Sort the rows by customer ID and order date.



DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
	CustomerID INT PRIMARY KEY,
	FirstName VARCHAR(40),
	LastName VARCHAR(40)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	CustomerID INT,
	OrderDate DATE,
	TotalAmount DECIMAL(10,2),
	FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Customers (CustomerID, FirstName,LastName)
VALUES
(101, 'ABDUL', 'HASEEB'),
(102, 'GHULAM', 'NABI')


INSERT INTO Orders(OrderID,CustomerID,OrderDate,TotalAmount)
VALUES
(1, 101, '2023-01-10', 50.00),
(2, 101, '2023-01-15', 75.50),
(3, 101, '2023-02-01', 120.00),
(4, 102, '2023-01-12', 45.00),
(5, 102, '2023-01-20', 60.50),
(6, 102, '2023-02-05', 90.00);

SELECT
	c.CustomerID,
	c.FirstName + ' ' + c.LastName AS fulL_name,
	o.OrderID,
	o.OrderDate,
	o.TotalAmount,
	SUM(o.TotalAmount) OVER (
	PARTITION BY c.CustomerID
	ORDER BY o.OrderDate ASC
	ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
	AS running_total
FROM
	Customers AS c
JOIN
	Orders AS o
ON c.CustomerID = o.CustomerID
ORDER BY
	c.CustomerID, 
	o.OrderID;
