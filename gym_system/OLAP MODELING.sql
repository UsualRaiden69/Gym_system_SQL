BEGIN;

DROP TABLE IF EXISTS olap.Fact_Revenue CASCADE;
DROP TABLE IF EXISTS olap.Fact_Attendance CASCADE;
DROP TABLE IF EXISTS olap.Bridge_Member_Class CASCADE;
DROP TABLE IF EXISTS olap.Dim_Trainer CASCADE;
DROP TABLE IF EXISTS olap.Dim_Membership CASCADE;
DROP TABLE IF EXISTS olap.Dim_Member CASCADE;
DROP TABLE IF EXISTS olap.Dim_Date CASCADE;
DROP TABLE IF EXISTS olap.Dim_Branch CASCADE;



CREATE TABLE olap.Dim_Branch (
    branch_id INT,
    branch_key INT,
    branch_name TEXT,
    city TEXT
);

CREATE TABLE olap.Dim_Member (
    member_id INT,
    member_key INT,
    full_name TEXT,
    gender TEXT,
	age INT
);

CREATE TABLE olap.Dim_Membership (
    membership_id INT,
    membership_key INT,
    membership_type TEXT,
    price NUMERIC
);

CREATE TABLE olap.Dim_Trainer (
    trainer_id INT,
    trainer_key INT,
    trainer_name TEXT,
    specialization TEXT,
    branch_id INT,
    start_date DATE,
    end_date DATE,
    is_current INT
);

CREATE TABLE olap.Dim_Date (
    date_key INT,
    full_date DATE,
    day INT,
    month INT,
    quarter INT,
    year INT
);

CREATE TABLE olap.Bridge_Member_Class (
    member_id INT,
    class_name TEXT
);

CREATE TABLE olap.Fact_Attendance (
    attendance_id INT,
    date_key INT,
    branch_key INT,
    member_key INT,
    visits INT
);

CREATE TABLE olap.Fact_Revenue (
    revenue_id INT,
    date_key INT,
    member_key INT,
    membership_key INT,
    amount NUMERIC
);

COMMIT;