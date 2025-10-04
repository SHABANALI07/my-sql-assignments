


--Exercise 6: Group Runners by Main Distance and Age

--Exercise:
--Display the distance and the number of runners there are for the following age categories: under 20, 20–29, 30–39, 40–49, and over 50. 
--Use the following column aliases: under_20, age_20_29, age_30_39, age_40_49, and over_50.


DROP TABLE IF EXISTS Runners;
CREATE TABLE Runners (
	RunnerID INT PRIMARY KEY,
	Distance VARCHAR(10),
	Age INT
);

INSERT INTO Runners (RunnerID, Distance, Age)
VALUES
(1, '5k', 15),   
(2, '5k', 25),    
(3, '5k', 32),    
(4, '10k', 45),
(5, '10k', 55),   
(6, '21k', 19), 
(7, '21k', 28),   
(8, '21k', 35); 

SELECT
	Distance,
	COUNT(CASE WHEN Age < 20 THEN 1 END) AS under_20,
	COUNT(CASE WHEN Age BETWEEN 20 AND 29 THEN 1 END) AS age_20_29,
	COUNT(CASE WHEN Age BETWEEN 30 AND 39 THEN 1 END) AS age_30_39,
	COUNT(CASE WHEN Age BETWEEN 40 AND 49 THEN 1 END) AS age_40_49,
	COUNT(CASE WHEN Age >= 50 THEN 1 END) AS age_over_50
FROM
	Runners
GROUP BY 
	Distance
ORDER BY
	Distance;
