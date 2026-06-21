
TRUNCATE TABLE Branches RESTART IDENTITY CASCADE;
TRUNCATE TABLE Branch_Hours RESTART IDENTITY CASCADE;
TRUNCATE TABLE Members RESTART IDENTITY CASCADE;
TRUNCATE TABLE Membership_Types RESTART IDENTITY CASCADE;
TRUNCATE TABLE Memberships RESTART IDENTITY CASCADE;
TRUNCATE TABLE Trainers RESTART IDENTITY CASCADE;
TRUNCATE TABLE Attendance RESTART IDENTITY CASCADE;
TRUNCATE TABLE Payments RESTART IDENTITY CASCADE;
TRUNCATE TABLE Equipment RESTART IDENTITY CASCADE;
TRUNCATE TABLE Equipment_Maintenance RESTART IDENTITY CASCADE;


COPY Branches
FROM 'C:\gym_system\branches.csv'
DELIMITER ','
CSV HEADER;

COPY Branch_Hours
FROM 'C:\gym_system\branch_hours.csv'
DELIMITER ','
CSV HEADER;

COPY Members
FROM 'C:\gym_system\members.csv'
DELIMITER ','
CSV HEADER;

COPY Membership_Types
FROM 'C:\gym_system\membership_types.csv'
DELIMITER ','
CSV HEADER;

COPY Memberships
FROM 'C:\gym_system\memberships.csv'
DELIMITER ','
CSV HEADER;

COPY Trainers
FROM 'C:\gym_system\trainers.csv'
DELIMITER ','
CSV HEADER;

COPY Attendance
FROM 'C:\gym_system\attendance.csv'
DELIMITER ','
CSV HEADER;

COPY Payments
FROM 'C:\gym_system\payments.csv'
DELIMITER ','
CSV HEADER;

COPY Equipment
FROM 'C:\gym_system\equipment.csv'
DELIMITER ','
CSV HEADER;

COPY Equipment_Maintenance
FROM 'C:\gym_system\equipment_maintenance.csv'
DELIMITER ','
CSV HEADER;

COPY Branches TO 'C:\gym_system\out_branches.csv' CSV HEADER;
COPY Members TO 'C:\gym_system\out_members.csv' CSV HEADER;
COPY Membership_Types TO 'C:\gym_system\out_membership_types.csv' CSV HEADER;
COPY Trainers TO 'C:\gym_system\out_trainers.csv' CSV HEADER;
COPY Attendance TO 'C:\gym_system\out_attendance.csv' CSV HEADER;
COPY Payments TO 'C:\gym_system\out_payments.csv' CSV HEADER;



SELECT COUNT(*) AS total_payments
FROM Payments;

SELECT member_id, SUM(amount) AS total_spent
FROM Payments
GROUP BY member_id
ORDER BY total_spent DESC;

SELECT branch_id, COUNT(*) AS total_visits
FROM Attendance
GROUP BY branch_id;

SELECT membership_type_id, COUNT(*) AS total_memberships
FROM Memberships
GROUP BY membership_type_id;

SELECT branch_id, SUM(amount) AS revenue_by_branch
FROM Payments
GROUP BY branch_id;