
DROP TABLE IF EXISTS Branches CASCADE;
DROP TABLE IF EXISTS Branch_Hours CASCADE;
DROP TABLE IF EXISTS Members CASCADE;
DROP TABLE IF EXISTS Membership_Types CASCADE;
DROP TABLE IF EXISTS Memberships CASCADE;
DROP TABLE IF EXISTS Trainers CASCADE;
DROP TABLE IF EXISTS Attendance CASCADE;
DROP TABLE IF EXISTS Payments CASCADE;
DROP TABLE IF EXISTS Equipment CASCADE;
DROP TABLE IF EXISTS Equipment_Maintenance CASCADE;


CREATE TABLE Branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE Branch_Hours (
    branch_hours_id INT PRIMARY KEY,
    branch_id INT,
    day_of_week VARCHAR(20),
    open_time TIME,
    close_time TIME,
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(50),
    join_date DATE,
    home_branch_id INT,
	gender VARCHAR(100),
	age INT,
    FOREIGN KEY (home_branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Membership_Types (
    membership_type_id INT PRIMARY KEY,
    membership_name VARCHAR(100),
    duration_days INT,
    price DECIMAL(10,2)
);

CREATE TABLE Memberships (
    membership_id INT PRIMARY KEY,
    member_id INT,
    membership_type_id INT,
    purchase_date DATE,
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (membership_type_id) REFERENCES Membership_Types(membership_type_id)
);

CREATE TABLE Trainers (
    trainer_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    specialization VARCHAR(100),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    member_id INT,
    branch_id INT,
    visit_date DATE,
    check_in_time TIME,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    member_id INT,
    membership_id INT,
    branch_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (membership_id) REFERENCES Memberships(membership_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY,
    branch_id INT,
    equipment_name VARCHAR(100),
    purchase_date DATE,
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Equipment_Maintenance (
    maintenance_id INT PRIMARY KEY,
    equipment_id INT,
    maintenance_date DATE,
    maintenance_cost DECIMAL(10,2),
    FOREIGN KEY (equipment_id) REFERENCES Equipment(equipment_id)
);

CREATE TABLE Trainer_Shifts (
    shift_id INT PRIMARY KEY,
    trainer_id INT,
    branch_id INT,
    shift_date DATE,
    start_time TIME,
    end_time TIME,
    FOREIGN KEY (trainer_id) REFERENCES Trainers(trainer_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

SELECT * FROM public.members;