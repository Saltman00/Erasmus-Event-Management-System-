
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema databaseproject
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `databaseproject` DEFAULT CHARACTER SET utf8 ;
USE `databaseproject` ;

-- -----------------------------------------------------
-- 5.1 TABLES CREATION
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `databaseproject`.`Local_Student` (
  `ID_Local` INT NOT NULL,
  `Name` VARCHAR(100) NOT NULL,
  `Degree_Program` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ID_Local`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Erasmus_Student` (
  `ID_Student` INT NOT NULL,
  `Name` VARCHAR(100) NOT NULL,
  `Country` VARCHAR(50) NOT NULL,
  `Dietary_Restrictions` VARCHAR(255) NULL DEFAULT NULL,
  `ID_Local` INT NOT NULL,
  PRIMARY KEY (`ID_Student`),
  CONSTRAINT `fk_Erasmus_Student_Local_Student`
    FOREIGN KEY (`ID_Local`) REFERENCES `databaseproject`.`Local_Student` (`ID_Local`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Student_Phone` (
  `ID_Student` INT NOT NULL,
  `Phone_Number` VARCHAR(20) NOT NULL,
  `Phone_Type` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`ID_Student`, `Phone_Number`),
  CONSTRAINT `fk_Student_Phone_Erasmus_Student`
    FOREIGN KEY (`ID_Student`) REFERENCES `databaseproject`.`Erasmus_Student` (`ID_Student`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Organizer` (
  `ID_Org` INT NOT NULL,
  `Name` VARCHAR(100) NOT NULL,
  `Role` VARCHAR(50) NOT NULL,
  `Supervisor_ID` INT NULL DEFAULT NULL,
  PRIMARY KEY (`ID_Org`),
  CONSTRAINT `fk_Organizer_Organizer`
    FOREIGN KEY (`Supervisor_ID`) REFERENCES `databaseproject`.`Organizer` (`ID_Org`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Organizer_Phone` (
  `ID_Org` INT NOT NULL,
  `Phone_Number` VARCHAR(20) NOT NULL,
  `Phone_Type` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`ID_Org`, `Phone_Number`),
  CONSTRAINT `fk_Organizer_Phone_Organizer`
    FOREIGN KEY (`ID_Org`) REFERENCES `databaseproject`.`Organizer` (`ID_Org`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Event` (
  `ID_Event` INT NOT NULL,
  `Title` VARCHAR(150) NOT NULL,
  `Type` VARCHAR(50) NOT NULL,
  `Date` DATETIME NOT NULL,
  `Max_Capacity` INT NOT NULL,
  `Street` VARCHAR(150) NOT NULL,
  `City` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`ID_Event`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Feedback` (
  `ID_Feedback` INT NOT NULL,
  `Rating` INT NOT NULL,
  `Comment` TEXT NULL,
  `ID_Student` INT NOT NULL,
  `ID_Event` INT NOT NULL,
  PRIMARY KEY (`ID_Feedback`),
  CONSTRAINT `fk_Feedback_Erasmus_Student`
    FOREIGN KEY (`ID_Student`) REFERENCES `databaseproject`.`Erasmus_Student` (`ID_Student`),
  CONSTRAINT `fk_Feedback_Event`
    FOREIGN KEY (`ID_Event`) REFERENCES `databaseproject`.`Event` (`ID_Event`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Registers` (
  `ID_Student` INT NOT NULL,
  `ID_Event` INT NOT NULL,
  `Registration_Date` DATETIME NOT NULL,
  `Payment_Status` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`ID_Student`, `ID_Event`),
  CONSTRAINT `fk_Registers_Erasmus_Student`
    FOREIGN KEY (`ID_Student`) REFERENCES `databaseproject`.`Erasmus_Student` (`ID_Student`),
  CONSTRAINT `fk_Registers_Event`
    FOREIGN KEY (`ID_Event`) REFERENCES `databaseproject`.`Event` (`ID_Event`));

CREATE TABLE IF NOT EXISTS `databaseproject`.`Manages` (
  `ID_Org` INT NOT NULL,
  `ID_Event` INT NOT NULL,
  PRIMARY KEY (`ID_Org`, `ID_Event`),
  CONSTRAINT `fk_Manages_Organizer`
    FOREIGN KEY (`ID_Org`) REFERENCES `databaseproject`.`Organizer` (`ID_Org`),
  CONSTRAINT `fk_Manages_Event`
    FOREIGN KEY (`ID_Event`) REFERENCES `databaseproject`.`Event` (`ID_Event`));

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- -----------------------------------------------------
-- 5.2 USERS
-- -----------------------------------------------------
CREATE USER 'coordinator'@'localhost' IDENTIFIED BY 'coord1234';
GRANT SELECT, INSERT, UPDATE, DELETE ON databaseproject.* TO 'coordinator'@'localhost';

CREATE USER 'student'@'localhost' IDENTIFIED BY 'student1234';
GRANT SELECT ON databaseproject.Event TO 'student'@'localhost';
GRANT SELECT, INSERT ON databaseproject.Feedback TO 'student'@'localhost';

-- -----------------------------------------------------
-- 5.3 DATA POPULATION (INSERTIONS)
-- -----------------------------------------------------
INSERT INTO `Local_Student` (`ID_Local`, `Name`, `Degree_Program`) VALUES 
(1, 'Tiago Silva', 'Computer Science'),
(2, 'Maria Costa', 'Economics');

INSERT INTO `Erasmus_Student` (`ID_Student`, `Name`, `Country`, `Dietary_Restrictions`, `ID_Local`) VALUES 
(101, 'Hans Müller', 'Germany', 'Vegan', 1),
(102, 'Elena Rossi', 'Italy', NULL, 2),
(103, 'Luc Dubois', 'France', 'Gluten-Free', 1);

INSERT INTO `Organizer` (`ID_Org`, `Name`, `Role`, `Supervisor_ID`) VALUES 
(1, 'Ana Pereira', 'President', NULL),
(2, 'João Santos', 'Event Coordinator', 1);

INSERT INTO `Event` (`ID_Event`, `Title`, `Type`, `Date`, `Max_Capacity`, `Street`, `City`) VALUES 
(1, 'Welcome Party', 'Social', '2026-09-15 22:00:00', 150, 'Rua Nova', 'Braga'),
(2, 'Gerês Hiking Trip', 'Trip', '2026-09-20 08:00:00', 50, 'Campus Gualtar', 'Braga');

INSERT INTO `Registers` (`ID_Student`, `ID_Event`, `Registration_Date`, `Payment_Status`) VALUES 
(101, 1, '2026-09-01 10:30:00', 'Completed'),
(102, 2, '2026-09-02 11:15:00', 'Pending'),
(103, 2, '2026-09-03 09:00:00', 'Completed');

INSERT INTO `Manages` (`ID_Org`, `ID_Event`) VALUES 
(1, 1),
(2, 2),
(2, 1);

-- -----------------------------------------------------
-- 5.5 VIEWS
-- -----------------------------------------------------
CREATE VIEW V_EventAttendance AS
SELECT e.Title AS Event_Name, e.Date AS Event_Date, es.Name AS Student_Name, es.Country AS Nationality, r.Payment_Status
FROM Event e
INNER JOIN Registers r ON e.ID_Event = r.ID_Event
INNER JOIN Erasmus_Student es ON r.ID_Student = es.ID_Student;

CREATE VIEW V_BuddyNetwork AS
SELECT es.Name AS Erasmus_Student, es.Country AS From_Country, ls.Name AS Local_Buddy, ls.Degree_Program AS Buddy_Major
FROM Erasmus_Student es
LEFT JOIN Local_Student ls ON es.ID_Local = ls.ID_Local;

CREATE VIEW V_FinancialControl AS
SELECT es.Name AS Student_Name, e.Title AS Event_Name, r.Registration_Date, r.Payment_Status
FROM Registers r
JOIN Erasmus_Student es ON r.ID_Student = es.ID_Student
JOIN Event e ON r.ID_Event = e.ID_Event
WHERE r.Payment_Status = 'Pending';

-- -----------------------------------------------------
-- 5.7 INDEXES
-- -----------------------------------------------------
CREATE INDEX idx_student_country ON Erasmus_Student (Country);
CREATE INDEX idx_event_date ON Event (Date);
CREATE INDEX idx_payment ON Registers (Payment_Status);

-- -----------------------------------------------------
-- 5.8 FUNCTIONS, PROCEDURES AND TRIGGERS
-- -----------------------------------------------------
DELIMITER $$
CREATE FUNCTION Get_Available_Spots(target_event_id INT) 
RETURNS INT DETERMINISTIC
BEGIN
    DECLARE total_cap INT;
    DECLARE reg_count INT;
    SELECT Max_Capacity INTO total_cap FROM Event WHERE ID_Event = target_event_id;
    SELECT COUNT(*) INTO reg_count FROM Registers WHERE ID_Event = target_event_id;
    RETURN total_cap - reg_count;
END $$
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE Complete_Payment(IN student_id INT, IN event_id INT)
BEGIN
    UPDATE Registers 
    SET Payment_Status = 'Completed' 
    WHERE ID_Student = student_id AND ID_Event = event_id;
END $$
DELIMITER ;

DELIMITER $$
CREATE TRIGGER Before_Registration_Insert
BEFORE INSERT ON Registers
FOR EACH ROW
BEGIN
    DECLARE spots_left INT;
    SET spots_left = Get_Available_Spots(NEW.ID_Event);
    IF spots_left <= 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: Event Full. Cannot Register.';
    END IF;
END $$
DELIMITER ;

-- -----------------------------------------------------
-- 5.6 TRANSLATION OF USER QUERIES INTO SQL (TESTING)
-- -----------------------------------------------------

-- Query 1: List all Erasmus students, their home country, and their assigned Local Buddy
SELECT es.Name AS Erasmus_Student, es.Country, ls.Name AS Local_Buddy
FROM Erasmus_Student es
INNER JOIN Local_Student ls ON es.ID_Local = ls.ID_Local;

-- Query 2: View the top 3 countries from which the most Erasmus students originate
SELECT Country, COUNT(ID_Student) AS Total_Students
FROM Erasmus_Student
GROUP BY Country
ORDER BY Total_Students DESC
LIMIT 3;

-- Query 3: List all events managed by a specific organizer (e.g., Organizer ID 2)
SELECT e.Title, e.Type, e.Date, e.City
FROM Event e
INNER JOIN Manages m ON e.ID_Event = m.ID_Event
WHERE m.ID_Org = 2;

-- Query 4: Find the event with the highest number of registered students
SELECT e.Title, COUNT(r.ID_Student) AS Total_Registrations
FROM Event e
INNER JOIN Registers r ON e.ID_Event = r.ID_Event
GROUP BY e.ID_Event
ORDER BY Total_Registrations DESC
LIMIT 1;

-- Query 5: List the contact numbers of students who have 'Pending' payments for a specific event
SELECT es.Name, sp.Phone_Number, r.Registration_Date
FROM Erasmus_Student es
INNER JOIN Registers r ON es.ID_Student = r.ID_Student
INNER JOIN Student_Phone sp ON es.ID_Student = sp.ID_Student
WHERE r.ID_Event = 2 AND r.Payment_Status = 'Pending';

-- Query 6: Check the real-time capacity (registered students vs max capacity) for all events
SELECT e.Title, e.Max_Capacity, COUNT(r.ID_Student) AS Occupied_Spots, 
       (e.Max_Capacity - COUNT(r.ID_Student)) AS Available_Spots
FROM Event e
LEFT JOIN Registers r ON e.ID_Event = r.ID_Event
GROUP BY e.ID_Event;

-- Query 7: View the average feedback rating and read comments for a specific event
SELECT e.Title, AVG(f.Rating) AS Average_Rating, f.Comment
FROM Event e
INNER JOIN Feedback f ON e.ID_Event = f.ID_Event
WHERE e.ID_Event = 1
GROUP BY f.ID_Feedback;

