CREATE TABLE Students (
    stID INT PRIMARY KEY,
    stName VARCHAR(100),
    StDept VARCHAR(50)
);

INSERT INTO Students (stID, stName, StDept) VALUES
(1,  'Aarav Sharma',    'Computer Science'),
(2,  'Priya Nair',      'Electronics'),
(3,  'Rohan Mehta',     'Mechanical'),
(4,  'Sneha Iyer',      'Computer Science'),
(5,  'Karthik Raj',     'Civil');


CREATE TABLE Marks (
    stdID INT,
    StdScore INT,
    SdGrade CHAR(2),
    FOREIGN KEY (stdID) REFERENCES Students(stID)
);

INSERT INTO Marks (stdID, StdScore, SdGrade) VALUES
(1,  92, 'A+'),
(2,  78, 'B+'),
(3,  65, 'C+'),
(4,  88, 'A'),
(5,  55, 'C');

CREATE TABLE Attendance (
    StdID INT,
    Attendence INT, 
    FOREIGN KEY (StdID) REFERENCES Students(stID)
);

INSERT INTO Attendance (StdID, Attendence) VALUES
(1,  95),
(2,  82),
(3,  74),
(4,  90),
(5,  60);


SELECT s.stName, s.StDept, m.StdScore, a.Attendence
FROM Students s
INNER JOIN Marks m ON s.stID = m.stdID
INNER JOIN Attendance a ON s.stID = a.StdID;