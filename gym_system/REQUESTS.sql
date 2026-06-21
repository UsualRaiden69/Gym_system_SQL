SELECT
    m.first_name,
    m.last_name,
    a.visit_date,
    a.check_in_time,
    b.branch_name
FROM Members m
JOIN Attendance a ON m.member_id = a.member_id
JOIN Branches b ON a.branch_id = b.branch_id
WHERE m.email = 'john@gmail.com';

SELECT
    b.branch_name,
    SUM(p.amount) AS total_revenue
FROM Payments p
JOIN Branches b ON p.branch_id = b.branch_id
GROUP BY b.branch_name
ORDER BY total_revenue DESC;

SELECT
    m.first_name,
    m.last_name,
    COUNT(a.attendance_id) AS total_visits
FROM Members m
JOIN Attendance a ON m.member_id = a.member_id
GROUP BY m.member_id
HAVING COUNT(a.attendance_id) > 1
ORDER BY total_visits DESC;

SELECT
    mt.membership_name,
    SUM(mt.price) AS total_income
FROM Memberships ms
JOIN Membership_Types mt ON ms.membership_type_id = mt.membership_type_id
GROUP BY mt.membership_name;

SELECT
    b.branch_name,
    SUM(em.maintenance_cost) AS total_maintenance_cost
FROM Equipment_Maintenance em
JOIN Equipment e ON em.equipment_id = e.equipment_id
JOIN Branches b ON e.branch_id = b.branch_id
GROUP BY b.branch_name;

SELECT
    b.branch_name,
    SUM(fr.revenue_amount) AS total_revenue
FROM Fact_Revenue fr
JOIN Dim_Branch b ON fr.branch_key = b.branch_key
GROUP BY b.branch_name
ORDER BY total_revenue DESC;

SELECT
    d.year,
    d.month,
    SUM(fr.revenue_amount) AS total_revenue
FROM Fact_Revenue fr
JOIN Dim_Date d ON fr.date_key = d.date_key
GROUP BY d.year, d.month
ORDER BY d.year, d.month;

SELECT
    b.branch_name,
    SUM(fa.visit_count) AS total_visits
FROM Fact_Attendance fa
JOIN Dim_Branch b ON fa.branch_key = b.branch_key
GROUP BY b.branch_name
ORDER BY total_visits DESC;

SELECT
    m.membership_name,
    SUM(fr.revenue_amount) AS total_revenue
FROM Fact_Revenue fr
JOIN Dim_Membership m ON fr.membership_key = m.membership_key
GROUP BY m.membership_name;

SELECT
    t.trainer_name,
    t.specialization,
    COUNT(*) AS activity_count
FROM Dim_Trainer t
JOIN Bridge_Member_Class bc ON bc.class_name IS NOT NULL
GROUP BY t.trainer_name, t.specialization
ORDER BY activity_count DESC;