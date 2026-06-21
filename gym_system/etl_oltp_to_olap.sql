BEGIN;

TRUNCATE TABLE olap.Fact_Revenue CASCADE;
TRUNCATE TABLE olap.Fact_Attendance CASCADE;
TRUNCATE TABLE olap.Dim_Trainer CASCADE;
TRUNCATE TABLE olap.Dim_Membership CASCADE;
TRUNCATE TABLE olap.Dim_Member CASCADE;
TRUNCATE TABLE olap.Dim_Date CASCADE;
TRUNCATE TABLE olap.Dim_Branch CASCADE;



INSERT INTO olap.Dim_Branch
(
    branch_id,
    branch_key,
    branch_name,
    city
)
SELECT
    branch_id,
    branch_id,
    branch_name,
    city
FROM oltp.Branches;



INSERT INTO olap.Dim_Date
(
    date_key,
    full_date,
    day,
    month,
    quarter,
    year
)
SELECT DISTINCT
    TO_CHAR(payment_date, 'YYYYMMDD')::INT,
    payment_date,
    EXTRACT(DAY FROM payment_date)::INT,
    EXTRACT(MONTH FROM payment_date)::INT,
    EXTRACT(QUARTER FROM payment_date)::INT,
    EXTRACT(YEAR FROM payment_date)::INT
FROM oltp.Payments;



INSERT INTO olap.Dim_Member
(
    member_id,
    member_key,
    full_name,
    gender,
    age
)
SELECT
    member_id,
    member_id,
    first_name || ' ' || last_name,
    gender,
    age
FROM oltp.Members;



INSERT INTO olap.Dim_Membership
(
    membership_key,
    membership_type_id,
    membership_name,
    duration_days,
    price
)
SELECT
    membership_type_id,
    membership_type_id,
    membership_name,
    duration_days,
    price
FROM oltp.Membership_Types;


INSERT INTO olap.Dim_Trainer
(
    trainer_id,
    trainer_key,
    trainer_name,
    specialization,
    branch_id,
    effective_from,
    effective_to,
    is_current
)
SELECT
    trainer_id,
    trainer_id,
    first_name || ' ' || last_name,
    specialization,
    branch_id,
    NULL,
    NULL,
    1
FROM oltp.Trainers;



INSERT INTO olap.Fact_Attendance
(
    attendance_key,
    date_key,
    branch_key,
    member_key,
    visit_count
)
SELECT
    attendance_id,
    TO_CHAR(visit_date, 'YYYYMMDD')::INT,
    branch_id,
    member_id,
    1
FROM oltp.Attendance;



INSERT INTO olap.Fact_Revenue
(
    revenue_key,
    date_key,
    branch_key,
    membership_key,
    revenue_amount
)
SELECT
    payment_id,
    TO_CHAR(payment_date, 'YYYYMMDD')::INT,
    branch_id,
    membership_id,
    amount
FROM oltp.Payments;

COMMIT;




SELECT b.branch_name, SUM(f.revenue_amount) AS total_revenue
FROM olap.Fact_Revenue f
JOIN olap.Dim_Branch b ON f.branch_key = b.branch_id
GROUP BY b.branch_name
ORDER BY total_revenue DESC;

SELECT m.membership_type, SUM(f.revenue_amount) AS total_revenue
FROM olap.Fact_Revenue f
JOIN olap.Dim_Membership m ON f.membership_key = m.membership_key
GROUP BY m.membership_type
ORDER BY total_revenue DESC;

SELECT b.branch_name, SUM(f.visit_count) AS total_visits
FROM olap.Fact_Attendance f
JOIN olap.Dim_Branch b ON f.branch_key = b.branch_id
GROUP BY b.branch_name
ORDER BY total_visits DESC;

SELECT d.year, SUM(f.revenue_amount) AS yearly_revenue
FROM olap.Fact_Revenue f
JOIN olap.Dim_Date d ON f.date_key = d.date_key
GROUP BY d.year
ORDER BY d.year;

SELECT d.month, SUM(f.visit_count) AS monthly_visits
FROM olap.Fact_Attendance f
JOIN olap.Dim_Date d ON f.date_key = d.date_key
GROUP BY d.month
ORDER BY d.month;