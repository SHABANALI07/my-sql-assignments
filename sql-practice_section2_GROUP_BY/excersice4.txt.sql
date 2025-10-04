

--Exercise 4: Organize Runners Into Groups

--Exercise:
--Select the main distance and the number of runners that run the given distance (runners_number). Display only those rows where the number 
--of runners is greater than 3.


DROP TABLE IF EXISTS Runners
CREATE TABLE Runners(
	RunnerID INT PRIMARY KEY,
	RunnerName NVARCHAR(30),
	Distance NVARCHAR(10)
);

INSERT INTO Runners (RunnerID, RunnerName, Distance)
VALUES
(1, 'Haseeb', '5k'),
(2, 'Tahir', '3k'),
(3, 'Naveed', '2k'),
(4, 'Muzammil', '5k'),
(5, 'Noman', '3k'),
(6, 'Maqbool', '5k'),
(7, 'Arbaz', '5k' ),
(8, 'Ahsan', '2k'),
(9, 'Talal', '2k');

SELECT 
	Distance AS main_distance,
	COUNT(*) AS runners_number
FROM
	Runners
GROUP BY 
	Distance
HAVING
	COUNT(*) > 3;

