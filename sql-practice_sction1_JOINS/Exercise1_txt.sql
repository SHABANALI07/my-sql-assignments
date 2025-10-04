DROP TABLE ClothingItems,Customers,Orders
CREATE TABLE ClothingItems (
    ItemID INT PRIMARY KEY,
    Name NVARCHAR(50),
    Color NVARCHAR(20)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    FavoriteColor NVARCHAR(20)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ItemID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ItemID) REFERENCES ClothingItems(ItemID)
);



INSERT INTO ClothingItems VALUES
(1, 'T-Shirt', 'Red'),
(2, 'Jeans', 'Blue'),
(3, 'Jacket', 'Black'),
(4, 'Cap', 'Blue');

INSERT INTO Customers VALUES
(1, 'Haseeb','Khan', 'Blue'),
(2, 'Tahir', 'Arain', 'Red'),
(3, 'Md', 'Ammar', 'Green');

INSERT INTO Orders VALUES
(1, 1, 2), -- Ali bought Jeans
(2, 1, 4), -- Ali bought Cap
(3, 2, 1), -- Sara bought T-Shirt
(4, 3, 3); -- Usman bought Jacket


SELECT 
    ci.Name AS clothes,
    ci.Color AS color,
    c.LastName,
    c.FirstName
FROM ClothingItems ci
JOIN Orders o 
    ON ci.ItemID = o.ItemID
JOIN Customers c 
    ON o.CustomerID = c.CustomerID
WHERE ci.Color = c.FavoriteColor
ORDER BY ci.Color ASC;


    