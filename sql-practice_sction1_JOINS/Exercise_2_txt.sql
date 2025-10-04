--Exercise 2: Get All Non-Buying Customers

--Exercise:

--Select the last name and first name of customers and the name of their favorite color for customers with no purchases.

DROP TABLE IF EXISTS ClothingItems, Customers, Orders
CREATE TABLE ClothingItems (
	ItemID INT PRIMARY KEY,
	name NVARCHAR(50),
	Color NVARCHAR(50)
);

CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
	LastName NVARCHAR(50),
	FirstName NVARCHAR(50),
	FavoriteColor NVARCHAR(200)
);

CREATE TABLE Orders (
	OrderID INT PRIMARY KEY,
	CustomerID INT,
	ItemID INT,
	FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ItemID) REFERENCES ClothingItems(ItemID)
);



INSERT INTO ClothingItems (ItemID, name, Color)
VALUES
(1, 'T-Shirt', 'Red'),
(2, 'Jeans', 'Blue'),
(3, 'Jacket', 'Black'),
(4, 'Cap', 'Blue'),
(5, 'Scarf', 'Green');


INSERT INTO Customers VALUES
(1, 'Haseeb','Khan', 'Blue'),
(2, 'Tahir', 'Arain', 'Red'),
(3, 'Md', 'Ammar', 'Green'),
(4, 'Ahsan', 'Khan','Black'),
(5, 'Bilal', 'Shah', 'Green');

INSERT INTO Orders VALUES
(1, 1, 2), 
(2, 1, 4), 
(3, 2, 1), 
(4, 3, 3),
(5, 5, 5);


SELECT
	cu.LastName,
	cu.FirstName,
	cu.FavoriteColor
FROM 
	Customers cu
LEFT JOIN Orders o
	ON cu.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL
ORDER BY cu.LastName, cu.FirstName