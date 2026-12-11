CREATE DATABASE  SportsDay2027;
USE SportsDay2027;

SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS EventResult,GameTeam,Game,EquipmentAllocation,StaffDuty,Supervision,
TeamMembership,MatchTeam,RelayTeam,Team,MedicalRestriction,Participation,HockeyEvent,
RugbyEvent,FootballEvent,RelayEvent,SprintEvent,Event,Equipment,Staff,Child,Class,AgeGroup;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE AgeGroup(AgeGroupID VARCHAR(10) PRIMARY KEY,GroupName VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE Class(ClassID VARCHAR(10) PRIMARY KEY,ClassName VARCHAR(30) NOT NULL UNIQUE,
 AgeGroupID VARCHAR(10) NOT NULL,FOREIGN KEY(AgeGroupID) REFERENCES AgeGroup(AgeGroupID));
CREATE TABLE Child(ChildID VARCHAR(10) PRIMARY KEY,FirstName VARCHAR(30) NOT NULL,
 LastName VARCHAR(30) NOT NULL,DateOfBirth DATE NOT NULL,Gender VARCHAR(10) NOT NULL,
 ClassID VARCHAR(10) NOT NULL,CHECK(Gender IN('Male','Female','Other')),
 FOREIGN KEY(ClassID) REFERENCES Class(ClassID));
CREATE TABLE Staff(StaffID VARCHAR(10) PRIMARY KEY,FirstName VARCHAR(30) NOT NULL,
 LastName VARCHAR(30) NOT NULL,Email VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Equipment(EquipmentID VARCHAR(10) PRIMARY KEY,EquipmentName VARCHAR(50) NOT NULL UNIQUE,
 AvailableQuantity INT NOT NULL CHECK(AvailableQuantity>=0));
CREATE TABLE Event(EventID VARCHAR(10) PRIMARY KEY,EventName VARCHAR(30) NOT NULL,
 EventDate DATE NOT NULL,StartTime TIME NOT NULL,EndTime TIME NOT NULL,CHECK(EndTime>StartTime));
CREATE TABLE SprintEvent(EventID VARCHAR(10) PRIMARY KEY,ClassID VARCHAR(10) NOT NULL,
 FOREIGN KEY(EventID) REFERENCES Event(EventID),FOREIGN KEY(ClassID) REFERENCES Class(ClassID));
CREATE TABLE RelayEvent(EventID VARCHAR(10) PRIMARY KEY,ClassID VARCHAR(10) NOT NULL,
 FOREIGN KEY(EventID) REFERENCES Event(EventID),FOREIGN KEY(ClassID) REFERENCES Class(ClassID));
CREATE TABLE FootballEvent(EventID VARCHAR(10) PRIMARY KEY,AgeGroupID VARCHAR(10) NOT NULL,
 FOREIGN KEY(EventID) REFERENCES Event(EventID),FOREIGN KEY(AgeGroupID) REFERENCES AgeGroup(AgeGroupID));
CREATE TABLE RugbyEvent(EventID VARCHAR(10) PRIMARY KEY,AgeGroupID VARCHAR(10) NOT NULL,
 FOREIGN KEY(EventID) REFERENCES Event(EventID),FOREIGN KEY(AgeGroupID) REFERENCES AgeGroup(AgeGroupID));
CREATE TABLE HockeyEvent(EventID VARCHAR(10) PRIMARY KEY,FOREIGN KEY(EventID) REFERENCES Event(EventID));
CREATE TABLE Participation(ChildID VARCHAR(10) NOT NULL,EventID VARCHAR(10) NOT NULL,
 RegistrationDate DATE NOT NULL,ParticipationStatus VARCHAR(20) NOT NULL DEFAULT 'Registered',
 PRIMARY KEY(ChildID,EventID),FOREIGN KEY(ChildID) REFERENCES Child(ChildID),
 FOREIGN KEY(EventID) REFERENCES Event(EventID),
 CHECK(ParticipationStatus IN('Registered','Participating','Withdrawn')));
CREATE TABLE MedicalRestriction(RestrictionID VARCHAR(10) PRIMARY KEY,ChildID VARCHAR(10) NOT NULL,
 EventID VARCHAR(10) NOT NULL,RestrictionDetails TEXT NOT NULL,UNIQUE(ChildID,EventID),
 FOREIGN KEY(ChildID) REFERENCES Child(ChildID),FOREIGN KEY(EventID) REFERENCES Event(EventID));
CREATE TABLE Team(TeamID VARCHAR(10) PRIMARY KEY,TeamName VARCHAR(50) NOT NULL,
 TeamType VARCHAR(20) NOT NULL,EventID VARCHAR(10) NOT NULL,UNIQUE(TeamName,EventID),
 FOREIGN KEY(EventID) REFERENCES Event(EventID),
 CHECK(TeamType IN('Relay','Football','Rugby')));
CREATE TABLE RelayTeam(TeamID VARCHAR(10) PRIMARY KEY,FOREIGN KEY(TeamID) REFERENCES Team(TeamID));
CREATE TABLE MatchTeam(TeamID VARCHAR(10) PRIMARY KEY,FOREIGN KEY(TeamID) REFERENCES Team(TeamID));
CREATE TABLE TeamMembership(TeamID VARCHAR(10) NOT NULL,ChildID VARCHAR(10) NOT NULL,
 JoinDate DATE NOT NULL,PRIMARY KEY(TeamID,ChildID),
 FOREIGN KEY(TeamID) REFERENCES Team(TeamID),FOREIGN KEY(ChildID) REFERENCES Child(ChildID));
CREATE TABLE Supervision(StaffID VARCHAR(10) NOT NULL,EventID VARCHAR(10) NOT NULL,
 StaffRole VARCHAR(50) NOT NULL,PRIMARY KEY(StaffID,EventID),
 FOREIGN KEY(StaffID) REFERENCES Staff(StaffID),FOREIGN KEY(EventID) REFERENCES Event(EventID));
CREATE TABLE StaffDuty(DutyID VARCHAR(10) PRIMARY KEY,StaffID VARCHAR(10) NOT NULL,
 DutyDescription VARCHAR(100) NOT NULL,FOREIGN KEY(StaffID) REFERENCES Staff(StaffID));
CREATE TABLE EquipmentAllocation(EquipmentID VARCHAR(10) NOT NULL,EventID VARCHAR(10) NOT NULL,
 Quantity INT NOT NULL CHECK(Quantity>0),PRIMARY KEY(EquipmentID,EventID),
 FOREIGN KEY(EquipmentID) REFERENCES Equipment(EquipmentID),FOREIGN KEY(EventID) REFERENCES Event(EventID));
CREATE TABLE Game(GameID VARCHAR(10) PRIMARY KEY,EventID VARCHAR(10) NOT NULL,
 GameDate DATE NOT NULL,GameComment TEXT NOT NULL,FOREIGN KEY(EventID) REFERENCES Event(EventID));
CREATE TABLE GameTeam(GameID VARCHAR(10) NOT NULL,TeamID VARCHAR(10) NOT NULL,
 TeamRole VARCHAR(20) NOT NULL,PRIMARY KEY(GameID,TeamID),
 FOREIGN KEY(GameID) REFERENCES Game(GameID),FOREIGN KEY(TeamID) REFERENCES Team(TeamID),
 CHECK(TeamRole IN('Home','Away')));
CREATE TABLE EventResult(ResultID VARCHAR(10) PRIMARY KEY,EventID VARCHAR(10) NOT NULL UNIQUE,
 WinningTeamID VARCHAR(10) NULL,WinningChildID VARCHAR(10) NULL,RecordedDate DATE NOT NULL,
 FOREIGN KEY(EventID) REFERENCES Event(EventID),FOREIGN KEY(WinningTeamID) REFERENCES Team(TeamID),
 FOREIGN KEY(WinningChildID) REFERENCES Child(ChildID),
 CHECK((WinningTeamID IS NOT NULL AND WinningChildID IS NULL) OR
       (WinningTeamID IS NULL AND WinningChildID IS NOT NULL)));
       
INSERT INTO AgeGroup VALUES('AG01','P1-P2'),('AG02','P3-P4'),('AG03','P5-P6'),('AG04','P7');
INSERT INTO Class VALUES('CL01','Primary 1','AG01'),('CL02','Primary 2','AG01'),
('CL03','Primary 3','AG02'),('CL04','Primary 4','AG02'),('CL05','Primary 5','AG03'),
('CL06','Primary 6','AG03'),('CL07','Primary 7','AG04');

INSERT INTO Child VALUES
('C001','Aarav','Sharma','2019-03-12','Male','CL01'),('C002','Anaya','Patel','2019-06-25','Female','CL01'),
('C015','Maya','Singh','2019-02-15','Female','CL01'),('C016','Arjun','Mehta','2019-05-20','Male','CL01'),
('C003','Noah','Wilson','2018-01-14','Male','CL02'),('C004','Olivia','Brown','2018-08-09','Female','CL02'),
('C017','Grace','Miller','2018-03-10','Female','CL02'),('C018','Daniel','Scott','2018-06-12','Male','CL02'),
('C005','Ethan','Smith','2017-04-17','Male','CL03'),('C006','Sophia','Taylor','2017-11-22','Female','CL03'),
('C019','Ella','Green','2017-01-18','Female','CL03'),('C020','Henry','Adams','2017-07-25','Male','CL03'),
('C007','Liam','Anderson','2016-02-05','Male','CL04'),('C008','Mia','Thomas','2016-09-19','Female','CL04'),
('C021','Chloe','King','2016-04-11','Female','CL04'),('C022','Jack','Wright','2016-08-16','Male','CL04'),
('C009','Lucas','Martin','2015-05-11','Male','CL05'),('C010','Isabella','Clark','2015-12-28','Female','CL05'),
('C023','Ava','Hill','2015-02-19','Female','CL05'),('C024','Leo','Turner','2015-09-23','Male','CL05'),
('C011','Oliver','Lewis','2014-07-03','Male','CL06'),('C012','Amelia','Walker','2014-10-16','Female','CL06'),
('C025','Lily','Evans','2014-03-14','Female','CL06'),('C026','Mason','Baker','2014-06-21','Male','CL06'),
('C013','James','Hall','2013-02-08','Male','CL07'),('C014','Emily','Young','2013-07-21','Female','CL07'),
('C027','Ruby','Collins','2013-01-09','Female','CL07'),('C028','Finn','Cooper','2013-05-17','Male','CL07');

INSERT INTO Staff VALUES
('S001','David','Wilson','david@school.example'),('S002','Sarah','Johnson','sarah@school.example'),
('S003','Michael','Brown','michael@school.example'),('S004','Emma','Taylor','emma@school.example'),
('S005','James','Anderson','james@school.example'),('S006','Rebecca','Thomas','rebecca@school.example');

INSERT INTO Equipment VALUES
('EQ001','Starting Whistle',5),('EQ002','Relay Baton',20),('EQ003','Football',10),
('EQ004','Rugby Ball',10),('EQ005','Hockey Stick',30),('EQ006','Goalpost',4),
('EQ007','Safety Cone',30),('EQ008','Hockey Net',2);

INSERT INTO Event VALUES
('E001','50m Sprint','2027-03-20','09:00','09:15'),('E002','50m Sprint','2027-03-20','09:15','09:30'),
('E003','50m Sprint','2027-03-20','09:30','09:45'),('E004','50m Sprint','2027-03-20','09:45','10:00'),
('E005','50m Sprint','2027-03-20','10:00','10:15'),('E006','50m Sprint','2027-03-20','10:15','10:30'),
('E007','50m Sprint','2027-03-20','10:30','10:45'),('E008','200m Relay','2027-03-20','11:00','11:15'),
('E009','200m Relay','2027-03-20','11:15','11:30'),('E010','200m Relay','2027-03-20','11:30','11:45'),
('E011','200m Relay','2027-03-20','11:45','12:00'),('E012','200m Relay','2027-03-20','12:00','12:15'),
('E013','200m Relay','2027-03-20','12:15','12:30'),('E014','200m Relay','2027-03-20','12:30','12:45'),
('E015','Football','2027-03-20','13:00','13:30'),('E016','Football','2027-03-20','13:30','14:00'),
('E017','Football','2027-03-20','14:00','14:30'),('E018','Football','2027-03-20','14:30','15:00'),
('E019','Rugby','2027-03-21','09:00','09:30'),('E020','Rugby','2027-03-21','09:30','10:00'),
('E021','Rugby','2027-03-21','10:00','10:30'),('E022','Rugby','2027-03-21','10:30','11:00'),
('E023','Hockey','2027-03-21','11:30','12:00');

INSERT INTO SprintEvent VALUES('E001','CL01'),('E002','CL02'),('E003','CL03'),('E004','CL04'),('E005','CL05'),('E006','CL06'),('E007','CL07');
INSERT INTO RelayEvent VALUES('E008','CL01'),('E009','CL02'),('E010','CL03'),('E011','CL04'),('E012','CL05'),('E013','CL06'),('E014','CL07');
INSERT INTO FootballEvent VALUES('E015','AG01'),('E016','AG02'),('E017','AG03'),('E018','AG04');
INSERT INTO RugbyEvent VALUES('E019','AG01'),('E020','AG02'),('E021','AG03'),('E022','AG04');
INSERT INTO HockeyEvent VALUES('E023');

INSERT INTO MedicalRestriction VALUES
('MR001','C001','E001','Temporary leg injury; excluded from this sprint'),
('MR002','C005','E023','Medical advice: avoid the hockey event'),
('MR003','C009','E005','Temporary restriction on this sprint');

INSERT INTO Participation(ChildID,EventID,RegistrationDate,ParticipationStatus)
SELECT C.ChildID,S.EventID,'2026-11-27','Registered' FROM Child C JOIN SprintEvent S ON S.ClassID=C.ClassID
WHERE NOT(C.ChildID='C001' AND S.EventID='E001') AND NOT(C.ChildID='C009' AND S.EventID='E005')
UNION ALL
SELECT C.ChildID,R.EventID,'2026-11-27','Registered' FROM Child C JOIN RelayEvent R ON R.ClassID=C.ClassID

UNION ALL
SELECT C.ChildID,F.EventID,'2026-11-27','Registered' FROM Child C JOIN Class CL ON CL.ClassID=C.ClassID
JOIN FootballEvent F ON F.AgeGroupID=CL.AgeGroupID
UNION ALL
SELECT C.ChildID,R.EventID,'2026-11-27','Registered' FROM Child C JOIN Class CL ON CL.ClassID=C.ClassID
JOIN RugbyEvent R ON R.AgeGroupID=CL.AgeGroupID
UNION ALL
SELECT ChildID,'E023','2026-11-27','Registered' FROM Child WHERE ChildID<>'C005';

INSERT INTO Team VALUES
('T001','Primary 1 Rockets','Relay','E008'),('T002','Primary 2 Stars','Relay','E009'),
('T003','Primary 3 Tigers','Relay','E010'),('T004','Primary 4 Eagles','Relay','E011'),
('T005','Primary 5 Lions','Relay','E012'),('T006','Primary 6 Panthers','Relay','E013'),
('T007','Primary 7 Falcons','Relay','E014'),
('T008','P1-P2 Football Falcons','Football','E015'),('T009','P1-P2 Football Eagles','Football','E015'),
('T010','P3-P4 Football Tigers','Football','E016'),('T011','P3-P4 Football Lions','Football','E016'),
('T012','P5-P6 Football Panthers','Football','E017'),('T013','P5-P6 Football Hawks','Football','E017'),
('T014','P7 Football Wolves','Football','E018'),('T015','P7 Football Bears','Football','E018'),
('T016','P1-P2 Rugby Falcons','Rugby','E019'),('T017','P1-P2 Rugby Eagles','Rugby','E019'),
('T018','P3-P4 Rugby Tigers','Rugby','E020'),('T019','P3-P4 Rugby Lions','Rugby','E020'),
('T020','P5-P6 Rugby Panthers','Rugby','E021'),('T021','P5-P6 Rugby Hawks','Rugby','E021'),
('T022','P7 Rugby Wolves','Rugby','E022'),('T023','P7 Rugby Bears','Rugby','E022');
INSERT INTO RelayTeam VALUES('T001'),('T002'),('T003'),('T004'),('T005'),('T006'),('T007');
INSERT INTO MatchTeam SELECT TeamID FROM Team WHERE TeamType IN('Football','Rugby');

INSERT INTO TeamMembership VALUES
('T001','C001','2026-11-27'),('T001','C002','2026-11-27'),('T001','C015','2026-11-27'),('T001','C016','2026-11-27'),
('T002','C003','2026-11-27'),('T002','C004','2026-11-27'),('T002','C017','2026-11-27'),('T002','C018','2026-11-27'),
('T003','C005','2026-11-27'),('T003','C006','2026-11-27'),('T003','C019','2026-11-27'),('T003','C020','2026-11-27'),
('T004','C007','2026-11-27'),('T004','C008','2026-11-27'),('T004','C021','2026-11-27'),('T004','C022','2026-11-27'),
('T005','C009','2026-11-27'),('T005','C010','2026-11-27'),('T005','C023','2026-11-27'),('T005','C024','2026-11-27'),
('T006','C011','2026-11-27'),('T006','C012','2026-11-27'),('T006','C025','2026-11-27'),('T006','C026','2026-11-27'),
('T007','C013','2026-11-27'),('T007','C014','2026-11-27'),('T007','C027','2026-11-27'),('T007','C028','2026-11-27'),
('T008','C001','2026-11-27'),('T008','C002','2026-11-27'),('T008','C015','2026-11-27'),('T008','C016','2026-11-27'),
('T009','C003','2026-11-27'),('T009','C004','2026-11-27'),('T009','C017','2026-11-27'),('T009','C018','2026-11-27'),
('T010','C005','2026-11-27'),('T010','C006','2026-11-27'),('T010','C019','2026-11-27'),('T010','C020','2026-11-27'),
('T011','C007','2026-11-27'),('T011','C008','2026-11-27'),('T011','C021','2026-11-27'),('T011','C022','2026-11-27'),
('T012','C009','2026-11-27'),('T012','C010','2026-11-27'),('T012','C023','2026-11-27'),('T012','C024','2026-11-27'),
('T013','C011','2026-11-27'),('T013','C012','2026-11-27'),('T013','C025','2026-11-27'),('T013','C026','2026-11-27'),
('T014','C013','2026-11-27'),('T014','C014','2026-11-27'),('T015','C027','2026-11-27'),('T015','C028','2026-11-27'),
('T016','C001','2026-11-27'),('T016','C002','2026-11-27'),('T016','C015','2026-11-27'),('T016','C016','2026-11-27'),
('T017','C003','2026-11-27'),('T017','C004','2026-11-27'),('T017','C017','2026-11-27'),('T017','C018','2026-11-27'),
('T018','C005','2026-11-27'),('T018','C006','2026-11-27'),('T018','C019','2026-11-27'),('T018','C020','2026-11-27'),
('T019','C007','2026-11-27'),('T019','C008','2026-11-27'),('T019','C021','2026-11-27'),('T019','C022','2026-11-27'),
('T020','C009','2026-11-27'),('T020','C010','2026-11-27'),('T020','C023','2026-11-27'),('T020','C024','2026-11-27'),
('T021','C011','2026-11-27'),('T021','C012','2026-11-27'),('T021','C025','2026-11-27'),('T021','C026','2026-11-27'),
('T022','C013','2026-11-27'),('T022','C014','2026-11-27'),('T023','C027','2026-11-27'),('T023','C028','2026-11-27');

INSERT INTO Supervision VALUES
('S001','E001','Sprint supervisor'),('S002','E002','Sprint supervisor'),('S003','E003','Sprint supervisor'),
('S004','E004','Sprint supervisor'),('S005','E005','Sprint supervisor'),('S006','E006','Sprint supervisor'),
('S001','E007','Sprint supervisor'),('S002','E008','Relay supervisor'),('S003','E009','Relay supervisor'),
('S004','E010','Relay supervisor'),('S005','E011','Relay supervisor'),('S006','E012','Relay supervisor'),
('S001','E013','Relay supervisor'),('S002','E014','Relay supervisor'),('S003','E015','Football referee'),
('S004','E016','Football referee'),('S005','E017','Football referee'),('S006','E018','Football referee'),
('S001','E019','Rugby referee'),('S002','E020','Rugby referee'),('S003','E021','Rugby referee'),
('S004','E022','Rugby referee'),('S005','E023','Hockey supervisor');

INSERT INTO StaffDuty VALUES
('D001','S001','Opening and event coordination'),('D002','S002','First aid coordination'),
('D003','S003','Recording results'),('D004','S004','Equipment preparation'),
('D005','S005','Participant registration'),('D006','S006','Closing ceremony coordination');

INSERT INTO EquipmentAllocation VALUES
('EQ001','E001',1),('EQ001','E002',1),('EQ001','E003',1),('EQ001','E004',1),
('EQ001','E005',1),('EQ001','E006',1),('EQ001','E007',1),
('EQ002','E008',4),('EQ002','E009',4),('EQ002','E010',4),('EQ002','E011',4),
('EQ002','E012',4),('EQ002','E013',4),('EQ002','E014',4),
('EQ003','E015',2),('EQ003','E016',2),('EQ003','E017',2),('EQ003','E018',2),
('EQ004','E019',2),('EQ004','E020',2),('EQ004','E021',2),('EQ004','E022',2),
('EQ005','E023',20),('EQ006','E015',2),('EQ006','E016',2),
('EQ007','E001',4),('EQ007','E008',4),('EQ007','E015',4),('EQ007','E019',4),('EQ008','E023',2);

INSERT INTO Game VALUES
('G001','E015','2027-03-20','P1-P2 football: Falcons 2, Eagles 1 (sample comment).'),
('G002','E016','2027-03-20','P3-P4 football: Tigers 1, Lions 0 (sample comment).'),
('G003','E017','2027-03-20','P5-P6 football: Panthers 3, Hawks 2 (sample comment).'),
('G004','E018','2027-03-20','P7 football: Wolves 2, Bears 0 (sample comment).'),
('G005','E019','2027-03-21','P1-P2 rugby: Falcons 1, Eagles 0 (sample comment).'),
('G006','E020','2027-03-21','P3-P4 rugby: Tigers 2, Lions 1 (sample comment).'),
('G007','E021','2027-03-21','P5-P6 rugby: Panthers 1, Hawks 1; Panthers recorded winner (sample).'),
('G008','E022','2027-03-21','P7 rugby: Wolves 2, Bears 1 (sample comment).');

INSERT INTO GameTeam VALUES
('G001','T008','Home'),('G001','T009','Away'),('G002','T010','Home'),('G002','T011','Away'),
('G003','T012','Home'),('G003','T013','Away'),('G004','T014','Home'),('G004','T015','Away'),
('G005','T016','Home'),('G005','T017','Away'),('G006','T018','Home'),('G006','T019','Away'),
('G007','T020','Home'),('G007','T021','Away'),('G008','T022','Home'),('G008','T023','Away');
INSERT INTO EventResult VALUES
('R001','E001',NULL,'C002','2027-03-20'),('R002','E002',NULL,'C004','2027-03-20'),
('R003','E003',NULL,'C006','2027-03-20'),('R004','E004',NULL,'C008','2027-03-20'),
('R005','E005',NULL,'C010','2027-03-20'),('R006','E006',NULL,'C012','2027-03-20'),
('R007','E007',NULL,'C014','2027-03-20'),
('R008','E008','T001',NULL,'2027-03-20'),('R009','E009','T002',NULL,'2027-03-20'),
('R010','E010','T003',NULL,'2027-03-20'),('R011','E011','T004',NULL,'2027-03-20'),
('R012','E012','T005',NULL,'2027-03-20'),('R013','E013','T006',NULL,'2027-03-20'),
('R014','E014','T007',NULL,'2027-03-20'),('R015','E015','T008',NULL,'2027-03-20'),
('R016','E016','T010',NULL,'2027-03-20'),('R017','E017','T012',NULL,'2027-03-20'),
('R018','E018','T014',NULL,'2027-03-20'),('R019','E019','T016',NULL,'2027-03-21'),
('R020','E020','T018',NULL,'2027-03-21'),('R021','E021','T020',NULL,'2027-03-21'),
('R022','E022','T022',NULL,'2027-03-21'),('R023','E023',NULL,'C002','2027-03-21');



-- Required assignment queries (1-7)
-- 1. Events and times
SELECT EventID,EventName,EventDate,StartTime,EndTime FROM Event ORDER BY EventDate,StartTime;
-- 2. Winners and event details
SELECT E.EventID,E.EventName,E.EventDate,E.StartTime,T.TeamName AS WinningTeam,
 CONCAT(C.FirstName,' ',C.LastName) AS WinningChild
FROM Event E LEFT JOIN EventResult R ON R.EventID=E.EventID
LEFT JOIN Team T ON T.TeamID=R.WinningTeamID LEFT JOIN Child C ON C.ChildID=R.WinningChildID
ORDER BY E.EventDate,E.StartTime;
-- 3. Staff not supervising events
SELECT S.StaffID,S.FirstName,S.LastName FROM Staff S
LEFT JOIN Supervision V ON V.StaffID=S.StaffID WHERE V.EventID IS NULL;
-- 4. Equipment grouped by event
SELECT E.EventID,E.EventName,Q.EquipmentName,A.Quantity FROM Event E
JOIN EquipmentAllocation A ON A.EventID=E.EventID JOIN Equipment Q ON Q.EquipmentID=A.EquipmentID
ORDER BY E.EventID,Q.EquipmentName;
-- 5. Children not participating in any event
SELECT C.ChildID,C.FirstName,C.LastName FROM Child C
LEFT JOIN Participation P ON P.ChildID=C.ChildID WHERE P.EventID IS NULL;
-- 6. Relay teams per class
SELECT C.ClassName,COUNT(T.TeamID) AS RelayTeamCount FROM Class C
LEFT JOIN RelayEvent R ON R.ClassID=C.ClassID
LEFT JOIN Team T ON T.EventID=R.EventID AND T.TeamType='Relay'
GROUP BY C.ClassID,C.ClassName ORDER BY C.ClassID;
-- 7. Event count per child
SELECT C.ChildID,C.FirstName,C.LastName,COUNT(P.EventID) AS EventsParticipated
FROM Child C LEFT JOIN Participation P ON P.ChildID=C.ChildID
 AND P.ParticipationStatus IN('Registered','Participating')
GROUP BY C.ChildID,C.FirstName,C.LastName ORDER BY EventsParticipated DESC,C.ChildID;

-- 8. Add a relay team: example transaction. Uncomment and use unused IDs/eligible children.
 START TRANSACTION;
 INSERT INTO Team VALUES('T024','Extra P1 Relay','Relay','E008');
 INSERT INTO RelayTeam VALUES('T024');
 INSERT INTO TeamMembership VALUES
 ('T024','C001',CURRENT_DATE),('T024','C002',CURRENT_DATE),
 ('T024','C015',CURRENT_DATE),('T024','C016',CURRENT_DATE);
 COMMIT;

-- 9. Change an event time: example (edit the values/event ID before running).
 UPDATE Event SET StartTime='09:05:00',EndTime='09:20:00' WHERE EventID='E001';

-- 10. Move a staff member: example transaction (only run if the intended old/new assignment is correct).
 START TRANSACTION;
 DELETE FROM Supervision WHERE StaffID='S006' AND EventID='E012';
 INSERT INTO Supervision VALUES('S006','E023','Hockey supervisor');
 COMMIT;

-- Audit checks: these should return no rows where noted.
SELECT 'Event' AS TableName,COUNT(*) AS RowCount FROM Event
UNION ALL SELECT 'Child',COUNT(*) FROM Child
UNION ALL SELECT 'Participation',COUNT(*) FROM Participation
UNION ALL SELECT 'Team',COUNT(*) FROM Team
UNION ALL SELECT 'TeamMembership',COUNT(*) FROM TeamMembership
UNION ALL SELECT 'Supervision',COUNT(*) FROM Supervision
UNION ALL SELECT 'Game',COUNT(*) FROM Game
UNION ALL SELECT 'EventResult',COUNT(*) FROM EventResult;

-- Events without a supervisor (expected: no rows)
SELECT E.EventID FROM Event E LEFT JOIN Supervision S ON S.EventID=E.EventID WHERE S.StaffID IS NULL;
-- Staff without any contribution (expected: no rows)
SELECT S.StaffID FROM Staff S LEFT JOIN Supervision V ON V.StaffID=S.StaffID
LEFT JOIN StaffDuty D ON D.StaffID=S.StaffID WHERE V.StaffID IS NULL AND D.StaffID IS NULL;
-- Participation conflicting with a medical restriction (expected: no rows)
SELECT P.ChildID,P.EventID FROM Participation P JOIN MedicalRestriction M
ON M.ChildID=P.ChildID AND M.EventID=P.EventID;
-- Team sizes
SELECT T.TeamID,T.TeamName,T.TeamType,COUNT(M.ChildID) AS NumberOfChildren
FROM Team T LEFT JOIN TeamMembership M ON M.TeamID=T.TeamID
GROUP BY T.TeamID,T.TeamName,T.TeamType ORDER BY T.TeamID;
