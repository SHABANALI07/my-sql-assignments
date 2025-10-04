



--Exercise 8: Compute Deltas Between Consecutive Orders

--Exercise:
--In this exercise, we're going to compute the difference between two consecutive orders from the same customer.

--Show the ID of the order (order_id), the ID of the customer (customer_id), the total_amount of the order, the total_amount of the previous
--order based on the order_date (name the column previous_value), and the difference between the total_amount of the current order and the 
--previous order (name the column delta).


DROP TABLE IF EXISTS Orders;

CREATE TABLE Orders(
	OrderID INT PRIMARY KEY,
	CustomerID INT,
	TotalAmount DECIMAL(10,2),
	OrderDate DATE
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(1, 101, '2024-01-01', 500),
(2, 101, '2024-01-10', 700),
(3, 101, '2024-01-20', 650),
(4, 102, '2024-01-05', 1200),
(5, 102, '2024-01-15', 1500),
(6, 103, '2024-02-01', 300);


SELECT
    OrderID,
    CustomerID,
    TotalAmount,
    LAG(TotalAmount) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS previous_value,
    TotalAmount - LAG(TotalAmount) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS delta
FROM 
    Orders
ORDER BY
    CustomerID,
    OrderDate;