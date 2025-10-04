


--Exercise 7: List the Top 3 Most Expensive Orders

--Exercise:
--Create a dense ranking of the orders based on their total_amount. The bigger the amount, the higher the order should be. If two orders have 
--the same total_amount, the older order should go higher (you'll have to add the column order_date to the ordering). Name the ranking column 
--rank. After that, select only the orders with the three highest dense rankings. Show the rank, order_id, and total_amount.


DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	OrderID INT PRIMARY KEY,
	OrderDate DATE,
	TotalAmount DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, OrderDate, TotalAmount)
VALUES
(1, '2017-1-1', 10000),
(2, '2020-1-4', 100000),
(3, '2022-1-10', 1000000),
(4, '2024-2-20', 10000000);


SELECT 
	ranked_orders.ranked,
	ranked_orders.OrderID,
	ranked_orders.TotalAmount
FROM (
	SELECT
		OrderID,
		OrderDate,
		TotalAmount,
		DENSE_RANK() OVER (ORDER BY TotalAmount DESC, OrderDate ASC) AS ranked
	FROM
		Orders
)AS ranked_orders
WHERE ranked_orders.ranked <= 3;
	
