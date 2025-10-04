--Exercise 5: How Many Runners Participate in Each Event

--Exercise:
--Display the event name and the number of club members that take part in this event (call this column runner_count). Note that there may be 
--events in which no club members participate. For these events, the runner_count should equal 0.



DROP TABLE IF EXISTS Events
CREATE TABLE Events (
	EventID INT PRIMARY KEY,
	EventName VARCHAR(80),
);

INSERT INTO Events (EventID, EventName)
VALUES 
(5, 'Relay Race'),
(1, 'Marathone'),
(2, 'Trail Race'),
(3, 'Fun Run'),
(4, 'Half ,Marathone')

DROP TABLE IF EXISTS ClubMembers
CREATE TABLE ClubMembers (
	MemberID INT PRIMARY KEY,
	MemberName VARCHAR(50),
);

INSERT INTO ClubMembers (MemberID, MemberName)
VALUES
(1, 'Haseeb'),
(2, 'Ghulam Nabi'),
(3, 'Naveed'),
(4, 'Muzammil'),
(5, 'Tahir')

DROP TABLE IF EXISTS Participation
CREATE TABLE Participation (
	EventID INT,
	MemberID INT,
	FOREIGN KEY (EventID) REFERENCES Events(EventID),
	FOREIGN KEY (MemberID) REFERENCES ClubMembers(MemberID)
);

INSERT INTO Participation (EventID, MemberID) 
VALUES 
(1,1),
(2,1),
(3,2),
(4,1);


SELECT 
    e.EventID,
    e.EventName,
    COUNT(p.MemberID) AS runner_count
FROM Events e
LEFT JOIN Participation p ON e.EventID = p.EventID
GROUP BY e.EventID, e.EventName
ORDER BY e.EventID;   